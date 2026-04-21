From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minecraftServers: move to by-name
Date: Tue, 21 Apr 2026 19:32:55 +0000
Message-ID: <512168.patch.2d2cc102be9f@nixpkgs.nixlore.dev>
In-Reply-To: <512168@nixpkgs.nixlore.dev>
References: <512168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512168/commits/2d2cc102be9fe97c729dc534b5179dc007171de6
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mi/minecraft-server/derivation.nix        |  55 ++++++
 pkgs/by-name/mi/minecraft-server/package.nix  |   1 +
 pkgs/by-name/mi/minecraft-server/update.py    | 159 ++++++++++++++++++
 .../by-name/mi/minecraft-server/versions.json | 122 ++++++++++++++
 pkgs/by-name/mi/minecraft-server/versions.nix |  50 ++++++
 pkgs/games/minecraft-servers/default.nix      |  34 ----
 pkgs/games/minecraft-servers/derivation.nix   |  55 ------
 pkgs/games/minecraft-servers/update.py        | 159 ------------------
 pkgs/games/minecraft-servers/versions.json    | 122 --------------
 pkgs/top-level/all-packages.nix               |   3 +-
 10 files changed, 388 insertions(+), 372 deletions(-)
 create mode 100644 pkgs/by-name/mi/minecraft-server/derivation.nix
 create mode 100644 pkgs/by-name/mi/minecraft-server/package.nix
 create mode 100755 pkgs/by-name/mi/minecraft-server/update.py
 create mode 100644 pkgs/by-name/mi/minecraft-server/versions.json
 create mode 100644 pkgs/by-name/mi/minecraft-server/versions.nix
 delete mode 100644 pkgs/games/minecraft-servers/default.nix
 delete mode 100644 pkgs/games/minecraft-servers/derivation.nix
 delete mode 100755 pkgs/games/minecraft-servers/update.py
 delete mode 100644 pkgs/games/minecraft-servers/versions.json

diff --git a/pkgs/by-name/mi/minecraft-server/derivation.nix b/pkgs/by-name/mi/minecraft-server/derivation.nix
new file mode 100644
index 000000000000..4192dff1ccf6
--- /dev/null
+++ b/pkgs/by-name/mi/minecraft-server/derivation.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  nixosTests,
+  jre_headless,
+  makeWrapper,
+  udev,
+  version,
+  url,
+  sha1,
+}:
+stdenv.mkDerivation {
+  pname = "minecraft-server";
+  inherit version;
+
+  src = fetchurl { inherit url sha1; };
+
+  preferLocalBuild = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 $src $out/lib/minecraft/server.jar
+
+    makeWrapper ${lib.getExe jre_headless} $out/bin/minecraft-server \
+      --append-flags "-jar $out/lib/minecraft/server.jar nogui" \
+      ${lib.optionalString stdenv.hostPlatform.isLinux "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ udev ]}"}
+
+    runHook postInstall
+  '';
+
+  dontUnpack = true;
+
+  passthru = {
+    tests = { inherit (nixosTests) minecraft-server; };
+    updateScript = ./update.py;
+  };
+
+  meta = {
+    description = "Minecraft Server";
+    homepage = "https://minecraft.net";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.unfreeRedistributable;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      thoughtpolice
+      tomberek
+      costrouc
+    ];
+    mainProgram = "minecraft-server";
+  };
+}
diff --git a/pkgs/by-name/mi/minecraft-server/package.nix b/pkgs/by-name/mi/minecraft-server/package.nix
new file mode 100644
index 000000000000..608bddaff15d
--- /dev/null
+++ b/pkgs/by-name/mi/minecraft-server/package.nix
@@ -0,0 +1 @@
+{ callPackage }: (callPackage ./versions.nix { }).vanilla
diff --git a/pkgs/by-name/mi/minecraft-server/update.py b/pkgs/by-name/mi/minecraft-server/update.py
new file mode 100755
index 000000000000..f272c8b71a84
--- /dev/null
+++ b/pkgs/by-name/mi/minecraft-server/update.py
@@ -0,0 +1,159 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i python3 -p python3Packages.requests python3Packages.dataclasses-json
+
+import json
+from dataclasses import dataclass, field
+from datetime import datetime
+from pathlib import Path
+from typing import Any, Dict, List, Optional
+
+import requests
+from dataclasses_json import DataClassJsonMixin, LetterCase, config
+from marshmallow import fields
+
+
+@dataclass
+class Download(DataClassJsonMixin):
+    sha1: str
+    size: int
+    url: str
+
+
+@dataclass
+class Version(DataClassJsonMixin):
+    id: str
+    type: str
+    url: str
+    time: datetime = field(
+        metadata=config(
+            encoder=datetime.isoformat,
+            decoder=datetime.fromisoformat,
+            mm_field=fields.DateTime(format="iso"),
+        )
+    )
+    release_time: datetime = field(
+        metadata=config(
+            encoder=datetime.isoformat,
+            decoder=datetime.fromisoformat,
+            mm_field=fields.DateTime(format="iso"),
+            letter_case=LetterCase.CAMEL,
+        )
+    )
+
+    def get_manifest(self) -> Any:
+        """Return the version's manifest."""
+        response = requests.get(self.url)
+        response.raise_for_status()
+        return response.json()
+
+    def get_downloads(self) -> Dict[str, Download]:
+        """
+        Return all downloadable files from the version's manifest, in Download
+        objects.
+        """
+        return {
+            download_name: Download.from_dict(download_info)
+            for download_name, download_info in self.get_manifest()["downloads"].items()
+        }
+
+    def get_java_version(self) -> Any:
+        """
+        Return the java version specified in a version's manifest, if it is
+        present. Versions <= 1.6 do not specify this.
+        """
+        return self.get_manifest().get("javaVersion", {}).get("majorVersion", None)
+
+    def get_server(self) -> Optional[Download]:
+        """
+        If the version has a server download available, return the Download
+        object for the server download. If the version does not have a server
+        download avilable, return None.
+        """
+        downloads = self.get_downloads()
+        if "server" in downloads:
+            return downloads["server"]
+        return None
+
+
+def get_versions() -> List[Version]:
+    """Return a list of Version objects for all available versions."""
+    response = requests.get(
+        "https://launchermeta.mojang.com/mc/game/version_manifest.json"
+    )
+    response.raise_for_status()
+    data = response.json()
+    return [Version.from_dict(version) for version in data["versions"]]
+
+
+def get_major_release(version_id: str) -> str:
+    """
+    Return the major release for a version. The major release for 1.17 and
+    1.17.1 is 1.17.
+    """
+    if not len(version_id.split(".")) >= 2:
+        raise ValueError(f"version not in expected format: '{version_id}'")
+    return ".".join(version_id.split(".")[:2])
+
+
+def group_major_releases(releases: List[Version]) -> Dict[str, List[Version]]:
+    """
+    Return a dictionary containing each version grouped by each major release.
+    The key "1.17" contains a list with two Version objects, one for "1.17"
+    and another for "1.17.1".
+    """
+    groups: Dict[str, List[Version]] = {}
+    for release in releases:
+        major_release = get_major_release(release.id)
+        if major_release not in groups:
+            groups[major_release] = []
+        groups[major_release].append(release)
+    return groups
+
+
+def get_latest_major_releases(releases: List[Version]) -> Dict[str, Version]:
+    """
+    Return a dictionary containing the latest version for each major release.
+    The latest major release for 1.16 is 1.16.5, so the key "1.16" contains a
+    Version object for 1.16.5.
+    """
+    return {
+        major_release: max(
+            (release for release in releases if get_major_release(release.id) == major_release),
+            key=lambda x: tuple(map(int, x.id.split('.'))),
+        )
+        for major_release in group_major_releases(releases)
+    }
+
+
+def generate() -> Dict[str, Dict[str, str]]:
+    """
+    Return a dictionary containing the latest url, sha1 and version for each major
+    release.
+    """
+    versions = get_versions()
+    releases = list(
+        filter(lambda version: version.type == "release", versions)
+    )  # remove snapshots and betas
+    latest_major_releases = get_latest_major_releases(releases)
+
+    servers = {
+        version: Download.schema().dump(download_info)  # Download -> dict
+        for version, download_info in {
+            version: value.get_server()
+            for version, value in latest_major_releases.items()
+        }.items()
+        if download_info is not None  # versions < 1.2 do not have a server
+    }
+    for server in servers.values():
+        del server["size"]  # don't need it
+
+    for version, server in servers.items():
+        server["version"] = latest_major_releases[version].id
+        server["javaVersion"] = latest_major_releases[version].get_java_version()
+    return servers
+
+
+if __name__ == "__main__":
+    with open(Path(__file__).parent / "versions.json", "w") as file:
+        json.dump(generate(), file, indent=2)
+        file.write("\n")
diff --git a/pkgs/by-name/mi/minecraft-server/versions.json b/pkgs/by-name/mi/minecraft-server/versions.json
new file mode 100644
index 000000000000..b9efdc695553
--- /dev/null
+++ b/pkgs/by-name/mi/minecraft-server/versions.json
@@ -0,0 +1,122 @@
+{
+  "1.21": {
+    "sha1": "64bb6d763bed0a9f1d632ec347938594144943ed",
+    "url": "https://piston-data.mojang.com/v1/objects/64bb6d763bed0a9f1d632ec347938594144943ed/server.jar",
+    "version": "1.21.11",
+    "javaVersion": 21
+  },
+  "1.20": {
+    "sha1": "145ff0858209bcfc164859ba735d4199aafa1eea",
+    "url": "https://piston-data.mojang.com/v1/objects/145ff0858209bcfc164859ba735d4199aafa1eea/server.jar",
+    "version": "1.20.6",
+    "javaVersion": 21
+  },
+  "1.19": {
+    "sha1": "8f3112a1049751cc472ec13e397eade5336ca7ae",
+    "url": "https://piston-data.mojang.com/v1/objects/8f3112a1049751cc472ec13e397eade5336ca7ae/server.jar",
+    "version": "1.19.4",
+    "javaVersion": 17
+  },
+  "1.18": {
+    "sha1": "c8f83c5655308435b3dcf03c06d9fe8740a77469",
+    "url": "https://piston-data.mojang.com/v1/objects/c8f83c5655308435b3dcf03c06d9fe8740a77469/server.jar",
+    "version": "1.18.2",
+    "javaVersion": 17
+  },
+  "1.17": {
+    "sha1": "a16d67e5807f57fc4e550299cf20226194497dc2",
+    "url": "https://piston-data.mojang.com/v1/objects/a16d67e5807f57fc4e550299cf20226194497dc2/server.jar",
+    "version": "1.17.1",
+    "javaVersion": 16
+  },
+  "1.16": {
+    "sha1": "1b557e7b033b583cd9f66746b7a9ab1ec1673ced",
+    "url": "https://piston-data.mojang.com/v1/objects/1b557e7b033b583cd9f66746b7a9ab1ec1673ced/server.jar",
+    "version": "1.16.5",
+    "javaVersion": 8
+  },
+  "1.15": {
+    "sha1": "bb2b6b1aefcd70dfd1892149ac3a215f6c636b07",
+    "url": "https://piston-data.mojang.com/v1/objects/bb2b6b1aefcd70dfd1892149ac3a215f6c636b07/server.jar",
+    "version": "1.15.2",
+    "javaVersion": 8
+  },
+  "1.14": {
+    "sha1": "3dc3d84a581f14691199cf6831b71ed1296a9fdf",
+    "url": "https://piston-data.mojang.com/v1/objects/3dc3d84a581f14691199cf6831b71ed1296a9fdf/server.jar",
+    "version": "1.14.4",
+    "javaVersion": 8
+  },
+  "1.13": {
+    "sha1": "3737db93722a9e39eeada7c27e7aca28b144ffa7",
+    "url": "https://piston-data.mojang.com/v1/objects/3737db93722a9e39eeada7c27e7aca28b144ffa7/server.jar",
+    "version": "1.13.2",
+    "javaVersion": 8
+  },
+  "1.12": {
+    "sha1": "886945bfb2b978778c3a0288fd7fab09d315b25f",
+    "url": "https://piston-data.mojang.com/v1/objects/886945bfb2b978778c3a0288fd7fab09d315b25f/server.jar",
+    "version": "1.12.2",
+    "javaVersion": 8
+  },
+  "1.11": {
+    "sha1": "f00c294a1576e03fddcac777c3cf4c7d404c4ba4",
+    "url": "https://piston-data.mojang.com/v1/objects/f00c294a1576e03fddcac777c3cf4c7d404c4ba4/server.jar",
+    "version": "1.11.2",
+    "javaVersion": 8
+  },
+  "1.10": {
+    "sha1": "3d501b23df53c548254f5e3f66492d178a48db63",
+    "url": "https://piston-data.mojang.com/v1/objects/3d501b23df53c548254f5e3f66492d178a48db63/server.jar",
+    "version": "1.10.2",
+    "javaVersion": 8
+  },
+  "1.9": {
+    "sha1": "edbb7b1758af33d365bf835eb9d13de005b1e274",
+    "url": "https://piston-data.mojang.com/v1/objects/edbb7b1758af33d365bf835eb9d13de005b1e274/server.jar",
+    "version": "1.9.4",
+    "javaVersion": 8
+  },
+  "1.8": {
+    "sha1": "b58b2ceb36e01bcd8dbf49c8fb66c55a9f0676cd",
+    "url": "https://launcher.mojang.com/v1/objects/b58b2ceb36e01bcd8dbf49c8fb66c55a9f0676cd/server.jar",
+    "version": "1.8.9",
+    "javaVersion": 8
+  },
+  "1.7": {
+    "sha1": "952438ac4e01b4d115c5fc38f891710c4941df29",
+    "url": "https://launcher.mojang.com/v1/objects/952438ac4e01b4d115c5fc38f891710c4941df29/server.jar",
+    "version": "1.7.10",
+    "javaVersion": 8
+  },
+  "1.6": {
+    "sha1": "050f93c1f3fe9e2052398f7bd6aca10c63d64a87",
+    "url": "https://launcher.mojang.com/v1/objects/050f93c1f3fe9e2052398f7bd6aca10c63d64a87/server.jar",
+    "version": "1.6.4",
+    "javaVersion": null
+  },
+  "1.5": {
+    "sha1": "f9ae3f651319151ce99a0bfad6b34fa16eb6775f",
+    "url": "https://launcher.mojang.com/v1/objects/f9ae3f651319151ce99a0bfad6b34fa16eb6775f/server.jar",
+    "version": "1.5.2",
+    "javaVersion": 8
+  },
+  "1.4": {
+    "sha1": "2f0ec8efddd2f2c674c77be9ddb370b727dec676",
+    "url": "https://launcher.mojang.com/v1/objects/2f0ec8efddd2f2c674c77be9ddb370b727dec676/server.jar",
+    "version": "1.4.7",
+    "javaVersion": 8
+  },
+  "1.3": {
+    "sha1": "3de2ae6c488135596e073a9589842800c9f53bfe",
+    "url": "https://launcher.mojang.com/v1/objects/3de2ae6c488135596e073a9589842800c9f53bfe/server.jar",
+    "version": "1.3.2",
+    "javaVersion": 8
+  },
+  "1.2": {
+    "sha1": "d8321edc9470e56b8ad5c67bbd16beba25843336",
+    "url": "https://launcher.mojang.com/v1/objects/d8321edc9470e56b8ad5c67bbd16beba25843336/server.jar",
+    "version": "1.2.5",
+    "javaVersion": 8
+  }
+}
diff --git a/pkgs/by-name/mi/minecraft-server/versions.nix b/pkgs/by-name/mi/minecraft-server/versions.nix
new file mode 100644
index 000000000000..c8f4aa2ad336
--- /dev/null
+++ b/pkgs/by-name/mi/minecraft-server/versions.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  javaPackages,
+  stdenv,
+  fetchurl,
+  nixosTests,
+  makeWrapper,
+  udev,
+}:
+let
+  versions = lib.importJSON ./versions.json;
+
+  latestVersion = lib.last (builtins.sort lib.versionOlder (builtins.attrNames versions));
+  escapeVersion = builtins.replaceStrings [ "." ] [ "-" ];
+
+  getJavaVersion = v: (builtins.getAttr "openjdk${toString v}" javaPackages.compiler).headless;
+
+  mkVersion = (
+    version: value: {
+      name = "vanilla-${escapeVersion version}";
+      value = import ./derivation.nix {
+        inherit
+          lib
+          stdenv
+          fetchurl
+          nixosTests
+          makeWrapper
+          udev
+          ;
+        inherit (value) version url sha1;
+        jre_headless = getJavaVersion (
+          if value.javaVersion == null then
+            8
+          else if value.javaVersion == 16 then
+            17
+          else
+            value.javaVersion
+        ); # versions <= 1.6 will default to 8
+      };
+    }
+  );
+
+  packages = lib.mapAttrs' mkVersion versions;
+in
+lib.recurseIntoAttrs (
+  packages
+  // {
+    vanilla = (mkVersion latestVersion versions.${latestVersion}).value;
+  }
+)
diff --git a/pkgs/games/minecraft-servers/default.nix b/pkgs/games/minecraft-servers/default.nix
deleted file mode 100644
index 0b5a9a28834b..000000000000
--- a/pkgs/games/minecraft-servers/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  callPackage,
-  lib,
-  javaPackages,
-}:
-let
-  versions = lib.importJSON ./versions.json;
-
-  latestVersion = lib.last (builtins.sort lib.versionOlder (builtins.attrNames versions));
-  escapeVersion = builtins.replaceStrings [ "." ] [ "-" ];
-
-  getJavaVersion = v: (builtins.getAttr "openjdk${toString v}" javaPackages.compiler).headless;
-
-  packages = lib.mapAttrs' (version: value: {
-    name = "vanilla-${escapeVersion version}";
-    value = callPackage ./derivation.nix {
-      inherit (value) version url sha1;
-      jre_headless = getJavaVersion (
-        if value.javaVersion == null then
-          8
-        else if value.javaVersion == 16 then
-          17
-        else
-          value.javaVersion
-      ); # versions <= 1.6 will default to 8
-    };
-  }) versions;
-in
-lib.recurseIntoAttrs (
-  packages
-  // {
-    vanilla = builtins.getAttr "vanilla-${escapeVersion latestVersion}" packages;
-  }
-)
diff --git a/pkgs/games/minecraft-servers/derivation.nix b/pkgs/games/minecraft-servers/derivation.nix
deleted file mode 100644
index 4192dff1ccf6..000000000000
--- a/pkgs/games/minecraft-servers/derivation.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  nixosTests,
-  jre_headless,
-  makeWrapper,
-  udev,
-  version,
-  url,
-  sha1,
-}:
-stdenv.mkDerivation {
-  pname = "minecraft-server";
-  inherit version;
-
-  src = fetchurl { inherit url sha1; };
-
-  preferLocalBuild = true;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 $src $out/lib/minecraft/server.jar
-
-    makeWrapper ${lib.getExe jre_headless} $out/bin/minecraft-server \
-      --append-flags "-jar $out/lib/minecraft/server.jar nogui" \
-      ${lib.optionalString stdenv.hostPlatform.isLinux "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ udev ]}"}
-
-    runHook postInstall
-  '';
-
-  dontUnpack = true;
-
-  passthru = {
-    tests = { inherit (nixosTests) minecraft-server; };
-    updateScript = ./update.py;
-  };
-
-  meta = {
-    description = "Minecraft Server";
-    homepage = "https://minecraft.net";
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.unfreeRedistributable;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      thoughtpolice
-      tomberek
-      costrouc
-    ];
-    mainProgram = "minecraft-server";
-  };
-}
diff --git a/pkgs/games/minecraft-servers/update.py b/pkgs/games/minecraft-servers/update.py
deleted file mode 100755
index f272c8b71a84..000000000000
--- a/pkgs/games/minecraft-servers/update.py
+++ /dev/null
@@ -1,159 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i python3 -p python3Packages.requests python3Packages.dataclasses-json
-
-import json
-from dataclasses import dataclass, field
-from datetime import datetime
-from pathlib import Path
-from typing import Any, Dict, List, Optional
-
-import requests
-from dataclasses_json import DataClassJsonMixin, LetterCase, config
-from marshmallow import fields
-
-
-@dataclass
-class Download(DataClassJsonMixin):
-    sha1: str
-    size: int
-    url: str
-
-
-@dataclass
-class Version(DataClassJsonMixin):
-    id: str
-    type: str
-    url: str
-    time: datetime = field(
-        metadata=config(
-            encoder=datetime.isoformat,
-            decoder=datetime.fromisoformat,
-            mm_field=fields.DateTime(format="iso"),
-        )
-    )
-    release_time: datetime = field(
-        metadata=config(
-            encoder=datetime.isoformat,
-            decoder=datetime.fromisoformat,
-            mm_field=fields.DateTime(format="iso"),
-            letter_case=LetterCase.CAMEL,
-        )
-    )
-
-    def get_manifest(self) -> Any:
-        """Return the version's manifest."""
-        response = requests.get(self.url)
-        response.raise_for_status()
-        return response.json()
-
-    def get_downloads(self) -> Dict[str, Download]:
-        """
-        Return all downloadable files from the version's manifest, in Download
-        objects.
-        """
-        return {
-            download_name: Download.from_dict(download_info)
-            for download_name, download_info in self.get_manifest()["downloads"].items()
-        }
-
-    def get_java_version(self) -> Any:
-        """
-        Return the java version specified in a version's manifest, if it is
-        present. Versions <= 1.6 do not specify this.
-        """
-        return self.get_manifest().get("javaVersion", {}).get("majorVersion", None)
-
-    def get_server(self) -> Optional[Download]:
-        """
-        If the version has a server download available, return the Download
-        object for the server download. If the version does not have a server
-        download avilable, return None.
-        """
-        downloads = self.get_downloads()
-        if "server" in downloads:
-            return downloads["server"]
-        return None
-
-
-def get_versions() -> List[Version]:
-    """Return a list of Version objects for all available versions."""
-    response = requests.get(
-        "https://launchermeta.mojang.com/mc/game/version_manifest.json"
-    )
-    response.raise_for_status()
-    data = response.json()
-    return [Version.from_dict(version) for version in data["versions"]]
-
-
-def get_major_release(version_id: str) -> str:
-    """
-    Return the major release for a version. The major release for 1.17 and
-    1.17.1 is 1.17.
-    """
-    if not len(version_id.split(".")) >= 2:
-        raise ValueError(f"version not in expected format: '{version_id}'")
-    return ".".join(version_id.split(".")[:2])
-
-
-def group_major_releases(releases: List[Version]) -> Dict[str, List[Version]]:
-    """
-    Return a dictionary containing each version grouped by each major release.
-    The key "1.17" contains a list with two Version objects, one for "1.17"
-    and another for "1.17.1".
-    """
-    groups: Dict[str, List[Version]] = {}
-    for release in releases:
-        major_release = get_major_release(release.id)
-        if major_release not in groups:
-            groups[major_release] = []
-        groups[major_release].append(release)
-    return groups
-
-
-def get_latest_major_releases(releases: List[Version]) -> Dict[str, Version]:
-    """
-    Return a dictionary containing the latest version for each major release.
-    The latest major release for 1.16 is 1.16.5, so the key "1.16" contains a
-    Version object for 1.16.5.
-    """
-    return {
-        major_release: max(
-            (release for release in releases if get_major_release(release.id) == major_release),
-            key=lambda x: tuple(map(int, x.id.split('.'))),
-        )
-        for major_release in group_major_releases(releases)
-    }
-
-
-def generate() -> Dict[str, Dict[str, str]]:
-    """
-    Return a dictionary containing the latest url, sha1 and version for each major
-    release.
-    """
-    versions = get_versions()
-    releases = list(
-        filter(lambda version: version.type == "release", versions)
-    )  # remove snapshots and betas
-    latest_major_releases = get_latest_major_releases(releases)
-
-    servers = {
-        version: Download.schema().dump(download_info)  # Download -> dict
-        for version, download_info in {
-            version: value.get_server()
-            for version, value in latest_major_releases.items()
-        }.items()
-        if download_info is not None  # versions < 1.2 do not have a server
-    }
-    for server in servers.values():
-        del server["size"]  # don't need it
-
-    for version, server in servers.items():
-        server["version"] = latest_major_releases[version].id
-        server["javaVersion"] = latest_major_releases[version].get_java_version()
-    return servers
-
-
-if __name__ == "__main__":
-    with open(Path(__file__).parent / "versions.json", "w") as file:
-        json.dump(generate(), file, indent=2)
-        file.write("\n")
diff --git a/pkgs/games/minecraft-servers/versions.json b/pkgs/games/minecraft-servers/versions.json
deleted file mode 100644
index b9efdc695553..000000000000
--- a/pkgs/games/minecraft-servers/versions.json
+++ /dev/null
@@ -1,122 +0,0 @@
-{
-  "1.21": {
-    "sha1": "64bb6d763bed0a9f1d632ec347938594144943ed",
-    "url": "https://piston-data.mojang.com/v1/objects/64bb6d763bed0a9f1d632ec347938594144943ed/server.jar",
-    "version": "1.21.11",
-    "javaVersion": 21
-  },
-  "1.20": {
-    "sha1": "145ff0858209bcfc164859ba735d4199aafa1eea",
-    "url": "https://piston-data.mojang.com/v1/objects/145ff0858209bcfc164859ba735d4199aafa1eea/server.jar",
-    "version": "1.20.6",
-    "javaVersion": 21
-  },
-  "1.19": {
-    "sha1": "8f3112a1049751cc472ec13e397eade5336ca7ae",
-    "url": "https://piston-data.mojang.com/v1/objects/8f3112a1049751cc472ec13e397eade5336ca7ae/server.jar",
-    "version": "1.19.4",
-    "javaVersion": 17
-  },
-  "1.18": {
-    "sha1": "c8f83c5655308435b3dcf03c06d9fe8740a77469",
-    "url": "https://piston-data.mojang.com/v1/objects/c8f83c5655308435b3dcf03c06d9fe8740a77469/server.jar",
-    "version": "1.18.2",
-    "javaVersion": 17
-  },
-  "1.17": {
-    "sha1": "a16d67e5807f57fc4e550299cf20226194497dc2",
-    "url": "https://piston-data.mojang.com/v1/objects/a16d67e5807f57fc4e550299cf20226194497dc2/server.jar",
-    "version": "1.17.1",
-    "javaVersion": 16
-  },
-  "1.16": {
-    "sha1": "1b557e7b033b583cd9f66746b7a9ab1ec1673ced",
-    "url": "https://piston-data.mojang.com/v1/objects/1b557e7b033b583cd9f66746b7a9ab1ec1673ced/server.jar",
-    "version": "1.16.5",
-    "javaVersion": 8
-  },
-  "1.15": {
-    "sha1": "bb2b6b1aefcd70dfd1892149ac3a215f6c636b07",
-    "url": "https://piston-data.mojang.com/v1/objects/bb2b6b1aefcd70dfd1892149ac3a215f6c636b07/server.jar",
-    "version": "1.15.2",
-    "javaVersion": 8
-  },
-  "1.14": {
-    "sha1": "3dc3d84a581f14691199cf6831b71ed1296a9fdf",
-    "url": "https://piston-data.mojang.com/v1/objects/3dc3d84a581f14691199cf6831b71ed1296a9fdf/server.jar",
-    "version": "1.14.4",
-    "javaVersion": 8
-  },
-  "1.13": {
-    "sha1": "3737db93722a9e39eeada7c27e7aca28b144ffa7",
-    "url": "https://piston-data.mojang.com/v1/objects/3737db93722a9e39eeada7c27e7aca28b144ffa7/server.jar",
-    "version": "1.13.2",
-    "javaVersion": 8
-  },
-  "1.12": {
-    "sha1": "886945bfb2b978778c3a0288fd7fab09d315b25f",
-    "url": "https://piston-data.mojang.com/v1/objects/886945bfb2b978778c3a0288fd7fab09d315b25f/server.jar",
-    "version": "1.12.2",
-    "javaVersion": 8
-  },
-  "1.11": {
-    "sha1": "f00c294a1576e03fddcac777c3cf4c7d404c4ba4",
-    "url": "https://piston-data.mojang.com/v1/objects/f00c294a1576e03fddcac777c3cf4c7d404c4ba4/server.jar",
-    "version": "1.11.2",
-    "javaVersion": 8
-  },
-  "1.10": {
-    "sha1": "3d501b23df53c548254f5e3f66492d178a48db63",
-    "url": "https://piston-data.mojang.com/v1/objects/3d501b23df53c548254f5e3f66492d178a48db63/server.jar",
-    "version": "1.10.2",
-    "javaVersion": 8
-  },
-  "1.9": {
-    "sha1": "edbb7b1758af33d365bf835eb9d13de005b1e274",
-    "url": "https://piston-data.mojang.com/v1/objects/edbb7b1758af33d365bf835eb9d13de005b1e274/server.jar",
-    "version": "1.9.4",
-    "javaVersion": 8
-  },
-  "1.8": {
-    "sha1": "b58b2ceb36e01bcd8dbf49c8fb66c55a9f0676cd",
-    "url": "https://launcher.mojang.com/v1/objects/b58b2ceb36e01bcd8dbf49c8fb66c55a9f0676cd/server.jar",
-    "version": "1.8.9",
-    "javaVersion": 8
-  },
-  "1.7": {
-    "sha1": "952438ac4e01b4d115c5fc38f891710c4941df29",
-    "url": "https://launcher.mojang.com/v1/objects/952438ac4e01b4d115c5fc38f891710c4941df29/server.jar",
-    "version": "1.7.10",
-    "javaVersion": 8
-  },
-  "1.6": {
-    "sha1": "050f93c1f3fe9e2052398f7bd6aca10c63d64a87",
-    "url": "https://launcher.mojang.com/v1/objects/050f93c1f3fe9e2052398f7bd6aca10c63d64a87/server.jar",
-    "version": "1.6.4",
-    "javaVersion": null
-  },
-  "1.5": {
-    "sha1": "f9ae3f651319151ce99a0bfad6b34fa16eb6775f",
-    "url": "https://launcher.mojang.com/v1/objects/f9ae3f651319151ce99a0bfad6b34fa16eb6775f/server.jar",
-    "version": "1.5.2",
-    "javaVersion": 8
-  },
-  "1.4": {
-    "sha1": "2f0ec8efddd2f2c674c77be9ddb370b727dec676",
-    "url": "https://launcher.mojang.com/v1/objects/2f0ec8efddd2f2c674c77be9ddb370b727dec676/server.jar",
-    "version": "1.4.7",
-    "javaVersion": 8
-  },
-  "1.3": {
-    "sha1": "3de2ae6c488135596e073a9589842800c9f53bfe",
-    "url": "https://launcher.mojang.com/v1/objects/3de2ae6c488135596e073a9589842800c9f53bfe/server.jar",
-    "version": "1.3.2",
-    "javaVersion": 8
-  },
-  "1.2": {
-    "sha1": "d8321edc9470e56b8ad5c67bbd16beba25843336",
-    "url": "https://launcher.mojang.com/v1/objects/d8321edc9470e56b8ad5c67bbd16beba25843336/server.jar",
-    "version": "1.2.5",
-    "javaVersion": 8
-  }
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17e4c27dcc3a..a041db627305 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11137,8 +11137,7 @@ with pkgs;
     enableServer = true;
   };
 
-  minecraftServers = import ../games/minecraft-servers { inherit callPackage lib javaPackages; };
-  minecraft-server = minecraftServers.vanilla; # backwards compatibility
+  minecraftServers = callPackage ../by-name/mi/minecraft-server/versions.nix { };
 
   luanti-client = luanti.override { buildServer = false; };
   luanti-server = luanti.override { buildClient = false; };
