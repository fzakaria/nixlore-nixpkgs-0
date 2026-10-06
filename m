From: "wrench-exile-legacy" <hello@wrenchd.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] papermc: migrate to pkgs/by-name
Date: Tue, 06 Oct 2026 11:32:21 +0000
Message-ID: <570845.patch.ceda6b3e7d24@nixpkgs.nixlore.dev>
In-Reply-To: <570845@nixpkgs.nixlore.dev>
References: <570845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570845/commits/ceda6b3e7d249e9cc1ae769282bdc9331f4de95a
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/papermc/derivation.nix |  61 ++++++
 pkgs/by-name/pa/papermc/package.nix    |  16 ++
 pkgs/by-name/pa/papermc/update.py      | 268 +++++++++++++++++++++++++
 pkgs/by-name/pa/papermc/versions.json  | 176 ++++++++++++++++
 pkgs/by-name/pa/papermc/versions.nix   |  26 +++
 pkgs/games/papermc/default.nix         |  28 ---
 pkgs/games/papermc/derivation.nix      |  61 ------
 pkgs/games/papermc/update.py           | 268 -------------------------
 pkgs/games/papermc/versions.json       | 176 ----------------
 pkgs/top-level/all-packages.nix        |   4 +-
 10 files changed, 548 insertions(+), 536 deletions(-)
 create mode 100644 pkgs/by-name/pa/papermc/derivation.nix
 create mode 100644 pkgs/by-name/pa/papermc/package.nix
 create mode 100755 pkgs/by-name/pa/papermc/update.py
 create mode 100644 pkgs/by-name/pa/papermc/versions.json
 create mode 100644 pkgs/by-name/pa/papermc/versions.nix
 delete mode 100644 pkgs/games/papermc/default.nix
 delete mode 100644 pkgs/games/papermc/derivation.nix
 delete mode 100755 pkgs/games/papermc/update.py
 delete mode 100644 pkgs/games/papermc/versions.json

diff --git a/pkgs/by-name/pa/papermc/derivation.nix b/pkgs/by-name/pa/papermc/derivation.nix
new file mode 100644
index 000000000000..78c46d0207f7
--- /dev/null
+++ b/pkgs/by-name/pa/papermc/derivation.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  makeBinaryWrapper,
+  jre,
+  version,
+  hash,
+  url,
+  udev,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "papermc";
+  inherit version hash;
+
+  src = fetchurl {
+    inherit url hash;
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D $src $out/share/papermc/papermc.jar
+
+    makeWrapper ${lib.getExe jre} "$out/bin/minecraft-server" \
+      --append-flags "-jar $out/share/papermc/papermc.jar nogui" \
+      ${lib.optionalString stdenvNoCC.hostPlatform.isLinux "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ udev ]}"}
+
+    runHook postInstall
+  '';
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ];
+
+  dontUnpack = true;
+  preferLocalBuild = true;
+  allowSubstitutes = false;
+
+  passthru = {
+    updateScript = {
+      command = [ ./update.py ];
+      supportedFeatures = [ "commit" ];
+    };
+  };
+
+  meta = {
+    description = "High-performance Minecraft Server";
+    homepage = "https://papermc.io/";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      aaronjanse
+      MayNiklas
+      wrench-exile-legacy
+    ];
+    mainProgram = "minecraft-server";
+  };
+})
diff --git a/pkgs/by-name/pa/papermc/package.nix b/pkgs/by-name/pa/papermc/package.nix
new file mode 100644
index 000000000000..11888c3dc69e
--- /dev/null
+++ b/pkgs/by-name/pa/papermc/package.nix
@@ -0,0 +1,16 @@
+{
+  callPackage,
+  javaPackages,
+  lib,
+  ...
+}:
+
+let
+  versions = builtins.fromJSON (builtins.readFile ./versions.json);
+  latestVersion = lib.last (builtins.sort lib.versionOlder (builtins.attrNames versions));
+  getJavaVersion = v: (builtins.getAttr "openjdk${toString v}" javaPackages.compiler).headless;
+in
+callPackage ./derivation.nix {
+  inherit (versions.${latestVersion}) url version hash;
+  jre = getJavaVersion versions.${latestVersion}.javaVersion;
+}
diff --git a/pkgs/by-name/pa/papermc/update.py b/pkgs/by-name/pa/papermc/update.py
new file mode 100755
index 000000000000..ace0a6fb0469
--- /dev/null
+++ b/pkgs/by-name/pa/papermc/update.py
@@ -0,0 +1,268 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i python -p "python3.withPackages (ps: with ps; [ps.requests ])"
+
+import base64
+import json
+import os
+import re
+from pathlib import Path
+from typing import Any
+
+import requests
+
+HEADERS = {"User-Agent": "nixpkgs/1.0.0 https://github.com/nixos/nixpkgs"}
+
+
+class Version:
+    def __init__(self, name: str):
+        self.name: str = name
+        self.hash: str | None = None
+        self.build_number: int | None = None
+        self.url: str | None = None
+        self.java_version: int | None = None
+
+    @property
+    def full_name(self):
+        v_name = f"{self.name}-{self.build_number}"
+
+        # this will probably never happen because the download of a build with NoneType in URL would fail
+        if not self.name or not self.build_number:
+            print(f"Warning: version '{v_name}' contains NoneType!")
+
+        return v_name
+
+
+class VersionManager:
+    def __init__(self, base_url: str = "https://fill.papermc.io/v3/projects/paper"):
+        self.versions: list[Version] = []
+        self.base_url: str = base_url
+
+    def fetch_versions(self, not_before_minor_version: int = 18):
+        """
+        Fetch all versions after given minor release
+        """
+
+        url = f"{self.base_url}/versions"
+        response = requests.get(url, headers=HEADERS)
+
+        try:
+            response.raise_for_status()
+
+        except requests.exceptions.HTTPError as e:
+            print(e)
+            return
+
+        release_versions = response.json()["versions"]
+
+        for version_name in release_versions:
+            version_id = version_name["version"]["id"]
+
+            # we only want versions that are not pre-releases
+            if ("pre" in version_id) or ("rc" in version_id):
+                continue
+
+            # split version string, convert to list ot int
+            version_split = version_id.split(".")
+            version_split = list(map(int, version_split))
+
+            # check if version is higher than 1.<not_before_sub_version>
+            if (version_split[0] > 1) or (
+                version_split[0] == 1 and version_split[1] >= not_before_minor_version
+            ):
+                self.versions.append(Version(version_id))
+
+    def fetch_latest_version_builds(self):
+        """
+        Set latest build number to each version
+        """
+
+        for version in self.versions:
+            body = self.fetch_latest_build(version.name)
+
+            # the latest build from the api
+            latest_build = body["id"]
+            version.build_number = latest_build
+
+            version.java_version = self.fetch_java_version(version.name)
+
+            # Grab the url from the api
+            download_info = body["downloads"]["server:default"]
+            version.url = download_info["url"]
+
+            hex_hash = download_info["checksums"]["sha256"]
+            raw_bytes = bytes.fromhex(hex_hash)
+
+            base64_encoded = base64.b64encode(raw_bytes).decode("utf-8")
+
+            version.hash = f"sha256-{base64_encoded}"
+
+    def fetch_latest_build(self, name: str) -> dict[str, Any]:
+        url = f"{self.base_url}/versions/{name}/builds/latest"
+        response = requests.get(url, headers=HEADERS)
+
+        # check that we've got a good response
+        try:
+            response.raise_for_status()
+            return response.json()
+        except requests.exceptions.HTTPError as e:
+            print(e)
+            return {}
+
+    def fetch_java_version(self, name: str):
+        url = f"{self.base_url}/versions/{name}"
+        response = requests.get(url, headers=HEADERS)
+
+        # check that we've got a good response
+        try:
+            response.raise_for_status()
+            return response.json()["version"]["java"]["version"]["minimum"]
+        except requests.exceptions.HTTPError as e:
+            print(e)
+            return
+
+    def generate_version_hashes(self):
+        """
+        Fetch and set the hashes for all registered versions (versions are downloaded to memory)
+        """
+
+        print("Fetching version hashes")
+        for version in self.versions:
+            url = (
+                f"{self.base_url}/versions/{version.name}/builds/{version.build_number}"
+            )
+            response = requests.get(url, headers=HEADERS)
+
+            # check that we've got a good response
+            try:
+                response.raise_for_status()
+
+            except requests.exceptions.HTTPError as e:
+                print(e)
+                return
+
+    def versions_to_dict(self) -> dict[str, Any]:
+        return {
+            version.name: {
+                "hash": version.hash,
+                "version": version.full_name,
+                "url": version.url,
+                "javaVersion": version.java_version,
+            }
+            for version in self.versions
+        }
+
+    def generate_version_dict(self) -> dict[str, Any]:
+        self.fetch_versions()
+        self.fetch_latest_version_builds()
+        return self.versions_to_dict()
+
+    @staticmethod
+    def find_version_json() -> str:
+        """
+        Find the versions.json file in the same directory as this script
+        """
+        return os.path.join(
+            os.path.dirname(os.path.realpath(__file__)), "versions.json"
+        )
+
+
+def get_latest(servers: dict[str, Any]) -> str | None:
+    return max(
+        (v.get("version") for v in servers.values()),
+        key=lambda x: tuple(map(int, re.split("[\\.|-]", x))) if x is not None else (),
+    )
+
+
+def slugify(version: str) -> str:
+    return version.replace(".", "_")
+
+
+def generate_commit(
+    previous_servers: dict[str, Any],
+    servers: dict[str, Any],
+    versions_file: Path,
+) -> list[dict[str, str | list[str]]]:
+    actions = []
+    commit_body_lines = []
+
+    old_latest = get_latest(previous_servers)
+    new_latest = get_latest(servers)
+
+    for major_version, server in servers.items():
+        version = server.get("version")
+        previous_server = previous_servers.get(major_version)
+
+        if version is None:
+            continue
+
+        attribute = f"papermcServers.papermc-{slugify(major_version)}"
+
+        if not previous_server:
+            # this version didn't exist before
+            # check if its now the latest version
+            if version == new_latest:
+                action = f"{old_latest} -> {new_latest}"
+                attribute = "papermc"
+            else:
+                action = f"init {version}"
+
+        else:
+            previous_version = previous_server.get("version")
+            if previous_version == version:
+                continue
+
+            action = f"{previous_version} -> {version}"
+
+        actions.append(action)
+
+        commit_body_lines.append(f"{attribute}: {action}")
+
+    if not commit_body_lines:
+        return []
+
+    if len(actions) == 1:
+        commit_message = commit_body_lines[0]
+
+        # the body should only be the release notes to avoid repetition
+        # if the release notes don't exist this will be blank
+        commit_body = "\n".join(commit_body_lines[1:]).strip()
+    else:
+        detailed_message = f"papermc: {', '.join(actions)}"
+
+        commit_message = (
+            detailed_message
+            if len(detailed_message) <= 72
+            else "papermc: update multiple versions"
+        )
+
+    commit_body = "\n".join(commit_body_lines).strip()
+
+    commit_json = {
+        "attrPath": "papermcServers.papermc",
+        "files": [str(versions_file)],
+        "commitMessage": commit_message,
+    }
+
+    if commit_body:
+        commit_json["commitBody"] = commit_body
+
+    return [commit_json]
+
+
+if __name__ == "__main__":
+    versions_file = Path(__file__).parent / "versions.json"
+
+    with open(versions_file, "r") as f:
+        old_versions = json.load(f)
+
+    version_manager = VersionManager()
+
+    new_versions = version_manager.generate_version_dict()
+
+    commit_json = generate_commit(old_versions, new_versions, versions_file)
+
+    with open(versions_file, "w") as f:
+        json.dump(new_versions, f, indent=4)
+        f.write("\n")
+
+    print(json.dumps(commit_json))
diff --git a/pkgs/by-name/pa/papermc/versions.json b/pkgs/by-name/pa/papermc/versions.json
new file mode 100644
index 000000000000..91b0369f0fca
--- /dev/null
+++ b/pkgs/by-name/pa/papermc/versions.json
@@ -0,0 +1,176 @@
+{
+    "26.3": {
+        "hash": "sha256-Ms9Kk1ReIYUlvEU2sBfGtdUIXSfUSdZCZqayO6TQy7k=",
+        "version": "26.3-143",
+        "url": "https://fill-data.papermc.io/v1/objects/32cf4a93545e218525bc4536b017c6b5d5085d27d449d64266a6b23ba4d0cbb9/paper-26.3-143.jar",
+        "javaVersion": 25
+    },
+    "26.2": {
+        "hash": "sha256-sdj2v6G2EB+o6Ue1MEHLO99VQOe4O2VHyhm6ft7+sIM=",
+        "version": "26.2-129",
+        "url": "https://fill-data.papermc.io/v1/objects/b1d8f6bfa1b6101fa8e947b53041cb3bdf5540e7b83b6547ca19ba7edefeb083/paper-26.2-129.jar",
+        "javaVersion": 25
+    },
+    "26.1.2": {
+        "hash": "sha256-HXCx2rnPSm3mFSCaU286RaIYYkAlPEKCE84hiKuV5fc=",
+        "version": "26.1.2-74",
+        "url": "https://fill-data.papermc.io/v1/objects/1d70b1dab9cf4a6de615209a536f3a45a2186240253c428213ce2188ab95e5f7/paper-26.1.2-74.jar",
+        "javaVersion": 25
+    },
+    "26.1.1": {
+        "hash": "sha256-Q9CO1Sx69On3J2kSJQGlwV+Zx6zgxCij7vBA/T9v28U=",
+        "version": "26.1.1-29",
+        "url": "https://fill-data.papermc.io/v1/objects/43d08ed52c7af4e9f72769122501a5c15f99c7ace0c428a3eef040fd3f6fdbc5/paper-26.1.1-29.jar",
+        "javaVersion": 25
+    },
+    "1.21.11": {
+        "hash": "sha256-X/70Ze7rXyo8I6JEGdl8Ua/X27SSP/Qt+aP1i7ocz7o=",
+        "version": "1.21.11-132",
+        "url": "https://fill-data.papermc.io/v1/objects/5ffef465eeeb5f2a3c23a24419d97c51afd7dbb4923ff42df9a3f58bba1ccfba/paper-1.21.11-132.jar",
+        "javaVersion": 21
+    },
+    "1.21.10": {
+        "hash": "sha256-FYcD91om+ELqZWs9xtdb89HsF2uXosNjhNC4Czhxr1M=",
+        "version": "1.21.10-130",
+        "url": "https://fill-data.papermc.io/v1/objects/158703f75a26f842ea656b3dc6d75bf3d1ec176b97a2c36384d0b80b3871af53/paper-1.21.10-130.jar",
+        "javaVersion": 21
+    },
+    "1.21.9": {
+        "hash": "sha256-rsAC53x1ZuSUlP3wVDC5YHj/0ddDDmUtTzOP75UeehA=",
+        "version": "1.21.9-59",
+        "url": "https://fill-data.papermc.io/v1/objects/aec002e77c7566e49494fdf05430b96078ffd1d7430e652d4f338fef951e7a10/paper-1.21.9-59.jar",
+        "javaVersion": 21
+    },
+    "1.21.8": {
+        "hash": "sha256-jefFLDsCQDUD0W+sWAA/Hv733XoCVnhoQ5J/qS7lfx4=",
+        "version": "1.21.8-60",
+        "url": "https://fill-data.papermc.io/v1/objects/8de7c52c3b02403503d16fac58003f1efef7dd7a0256786843927fa92ee57f1e/paper-1.21.8-60.jar",
+        "javaVersion": 21
+    },
+    "1.21.7": {
+        "hash": "sha256-g4OBiGmcsoN+VbiQ+xodOa0HEChe1jP7+fwU6fR84Hg=",
+        "version": "1.21.7-32",
+        "url": "https://fill-data.papermc.io/v1/objects/83838188699cb2837e55b890fb1a1d39ad0710285ed633fbf9fc14e9f47ce078/paper-1.21.7-32.jar",
+        "javaVersion": 21
+    },
+    "1.21.6": {
+        "hash": "sha256-NeLfpms0kbnS8LsDNnn6WsoeH98JfnoGqAzor+2lwhQ=",
+        "version": "1.21.6-48",
+        "url": "https://fill-data.papermc.io/v1/objects/35e2dfa66b3491b9d2f0bb033679fa5aca1e1fdf097e7a06a80ce8afeda5c214/paper-1.21.6-48.jar",
+        "javaVersion": 21
+    },
+    "1.21.5": {
+        "hash": "sha256-KuauIq30F2mXRuD4n8LvbLbuBQpfZgjO5Y8FNdYLUJ4=",
+        "version": "1.21.5-114",
+        "url": "https://fill-data.papermc.io/v1/objects/2ae6ae22adf417699746e0f89fc2ef6cb6ee050a5f6608cee58f0535d60b509e/paper-1.21.5-114.jar",
+        "javaVersion": 21
+    },
+    "1.21.4": {
+        "hash": "sha256-XuT1QvYooUxkRBCwjJTqQudy700p/pKXNja2gT1Or/w=",
+        "version": "1.21.4-232",
+        "url": "https://fill-data.papermc.io/v1/objects/5ee4f542f628a14c644410b08c94ea42e772ef4d29fe92973636b6813d4eaffc/paper-1.21.4-232.jar",
+        "javaVersion": 21
+    },
+    "1.21.3": {
+        "hash": "sha256-h+lz4dM46Gnn/bxLj63BV517sCRqDgz25XAKzmyLwX4=",
+        "version": "1.21.3-83",
+        "url": "https://fill-data.papermc.io/v1/objects/87e973e1d338e869e7fdbc4b8fadc1579d7bb0246a0e0cf6e5700ace6c8bc17e/paper-1.21.3-83.jar",
+        "javaVersion": 21
+    },
+    "1.21.1": {
+        "hash": "sha256-Ob2MALnhjekdyr08w9z6UyhoWlO3GHovYygMIuLSh7k=",
+        "version": "1.21.1-133",
+        "url": "https://fill-data.papermc.io/v1/objects/39bd8c00b9e18de91dcabd3cc3dcfa5328685a53b7187a2f63280c22e2d287b9/paper-1.21.1-133.jar",
+        "javaVersion": 21
+    },
+    "1.21": {
+        "hash": "sha256-q5uxr8POppeKDAPOhEiqZU/oqcTd3zQefL2hsO2qc/U=",
+        "version": "1.21-130",
+        "url": "https://fill-data.papermc.io/v1/objects/ab9bb1afc3cea6978a0c03ce8448aa654fe8a9c4dddf341e7cbda1b0edaa73f5/paper-1.21-130.jar",
+        "javaVersion": 21
+    },
+    "1.20.6": {
+        "hash": "sha256-SwEfWttfbHIAdoaiIxdPzoLzGutLNPr0ZSq8hAtH5kA=",
+        "version": "1.20.6-151",
+        "url": "https://fill-data.papermc.io/v1/objects/4b011f5adb5f6c72007686a223174fce82f31aeb4b34faf4652abc840b47e640/paper-1.20.6-151.jar",
+        "javaVersion": 21
+    },
+    "1.20.5": {
+        "hash": "sha256-PNfaL435LggqUBo5xnSqs8A0Pt0Xm4b1usyuv8mXQTI=",
+        "version": "1.20.5-22",
+        "url": "https://fill-data.papermc.io/v1/objects/3cd7da2f8df92e082a501a39c674aab3c0343edd179b86f5baccaebfc9974132/paper-1.20.5-22.jar",
+        "javaVersion": 21
+    },
+    "1.20.4": {
+        "hash": "sha256-yr7TrnfPVd66fH2HIryc/V6ZEgHCEWZfkmVhbZ/lx3s=",
+        "version": "1.20.4-499",
+        "url": "https://fill-data.papermc.io/v1/objects/cabed3ae77cf55deba7c7d8722bc9cfd5e991201c211665f9265616d9fe5c77b/paper-1.20.4-499.jar",
+        "javaVersion": 17
+    },
+    "1.20.2": {
+        "hash": "sha256-ujQKg1rEC4Vjqn7aHNZHmhGnYjQJyJosNc2ddJDtF6c=",
+        "version": "1.20.2-318",
+        "url": "https://fill-data.papermc.io/v1/objects/ba340a835ac40b8563aa7eda1cd6479a11a7623409c89a2c35cd9d7490ed17a7/paper-1.20.2-318.jar",
+        "javaVersion": 17
+    },
+    "1.20.1": {
+        "hash": "sha256-I0qbMgmBAMb8EWZk1k42zNtYtbZJrw+AvMywiwJV6uo=",
+        "version": "1.20.1-196",
+        "url": "https://fill-data.papermc.io/v1/objects/234a9b32098100c6fc116664d64e36ccdb58b5b649af0f80bcccb08b0255eaea/paper-1.20.1-196.jar",
+        "javaVersion": 17
+    },
+    "1.20": {
+        "hash": "sha256-HkzPwFmfSR7m/uRFXTciMyrF14WE/M1Vy7O1HhFQRQU=",
+        "version": "1.20-17",
+        "url": "https://fill-data.papermc.io/v1/objects/1e4ccfc0599f491ee6fee4455d3722332ac5d78584fccd55cbb3b51e11504505/paper-1.20-17.jar",
+        "javaVersion": 17
+    },
+    "1.19.4": {
+        "hash": "sha256-5YfXjLo+me+MS8JM8gzDvbvonjOwtXIHBEavTra+XM8=",
+        "version": "1.19.4-550",
+        "url": "https://fill-data.papermc.io/v1/objects/e587d78cba3e99ef8c4bc24cf20cc3bdbbe89e33b0b572070446af4eb6be5ccf/paper-1.19.4-550.jar",
+        "javaVersion": 17
+    },
+    "1.19.3": {
+        "hash": "sha256-MAfyxjjV8E7TK2raozBT/jY0zPp0NFyD0+pJgtONtdw=",
+        "version": "1.19.3-448",
+        "url": "https://fill-data.papermc.io/v1/objects/3007f2c638d5f04ed32b6adaa33053fe3634ccfa74345c83d3ea4982d38db5dc/paper-1.19.3-448.jar",
+        "javaVersion": 17
+    },
+    "1.19.2": {
+        "hash": "sha256-LrXHRZ7JS83Fl+1xHVSaOrSw/aE+QSoHkqGgabWQOGQ=",
+        "version": "1.19.2-307",
+        "url": "https://fill-data.papermc.io/v1/objects/2eb5c7459ec94bcdc597ed711d549a3ab4b0fda13e412a0792a1a069b5903864/paper-1.19.2-307.jar",
+        "javaVersion": 17
+    },
+    "1.19.1": {
+        "hash": "sha256-Wv4jofreksVHEk+odLx9kI+mdvSfCYefqHYiS2Lp1Rs=",
+        "version": "1.19.1-111",
+        "url": "https://fill-data.papermc.io/v1/objects/5afe23a1fade92c547124fa874bc7d908fa676f49f09879fa876224b62e9d51b/paper-1.19.1-111.jar",
+        "javaVersion": 17
+    },
+    "1.19": {
+        "hash": "sha256-DTnKzFGneysHHhzoYvy/C0pL1mjMfosxNZjYT6Cfq6w=",
+        "version": "1.19-81",
+        "url": "https://fill-data.papermc.io/v1/objects/0d39cacc51a77b2b071e1ce862fcbf0b4a4bd668cc7e8b313598d84fa09fabac/paper-1.19-81.jar",
+        "javaVersion": 17
+    },
+    "1.18.2": {
+        "hash": "sha256-BXjxj01jK0lLRo7FaztBS1tW/qCH7n05z23N9MnQHwU=",
+        "version": "1.18.2-388",
+        "url": "https://fill-data.papermc.io/v1/objects/0578f18f4d632b494b468ec56b3b414b5b56fea087ee7d39cf6dcdf4c9d01f05/paper-1.18.2-388.jar",
+        "javaVersion": 17
+    },
+    "1.18.1": {
+        "hash": "sha256-qUkXpEcsLLyZB6FcZmu7eE+V7Ne1PHe8CP5xED5Uh/U=",
+        "version": "1.18.1-216",
+        "url": "https://fill-data.papermc.io/v1/objects/a94917a4472c2cbc9907a15c666bbb784f95ecd7b53c77bc08fe71103e5487f5/paper-1.18.1-216.jar",
+        "javaVersion": 17
+    },
+    "1.18": {
+        "hash": "sha256-PJlfINrk5OIdVVT6yVegqKXIW9W/NJFfrEtPFuDvEBs=",
+        "version": "1.18-66",
+        "url": "https://fill-data.papermc.io/v1/objects/3c995f20dae4e4e21d5554fac957a0a8a5c85bd5bf34915fac4b4f16e0ef101b/paper-1.18-66.jar",
+        "javaVersion": 17
+    }
+}
diff --git a/pkgs/by-name/pa/papermc/versions.nix b/pkgs/by-name/pa/papermc/versions.nix
new file mode 100644
index 000000000000..e7912079b561
--- /dev/null
+++ b/pkgs/by-name/pa/papermc/versions.nix
@@ -0,0 +1,26 @@
+{
+  callPackage,
+  javaPackages,
+  lib,
+  ...
+}:
+let
+  versions = builtins.fromJSON (builtins.readFile ./versions.json);
+  latestVersion = lib.last (builtins.sort lib.versionOlder (builtins.attrNames versions));
+  escapeVersion = builtins.replaceStrings [ "." ] [ "_" ];
+  getJavaVersion = v: (builtins.getAttr "openjdk${toString v}" javaPackages.compiler).headless;
+
+  packages = lib.mapAttrs' (version: value: {
+    name = "papermc-${escapeVersion version}";
+    value = callPackage ./derivation.nix {
+      inherit (value) url version hash;
+      jre = getJavaVersion value.javaVersion;
+    };
+  }) versions;
+in
+lib.recurseIntoAttrs (
+  packages
+  // {
+    papermc = builtins.getAttr "papermc-${escapeVersion latestVersion}" packages;
+  }
+)
diff --git a/pkgs/games/papermc/default.nix b/pkgs/games/papermc/default.nix
deleted file mode 100644
index 20c4a349c3db..000000000000
--- a/pkgs/games/papermc/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-let
-  versions = builtins.fromJSON (builtins.readFile ./versions.json);
-in
-{
-  callPackage,
-  javaPackages,
-  lib,
-  ...
-}:
-let
-  latestVersion = lib.last (builtins.sort lib.versionOlder (builtins.attrNames versions));
-  escapeVersion = builtins.replaceStrings [ "." ] [ "_" ];
-  getJavaVersion = v: (builtins.getAttr "openjdk${toString v}" javaPackages.compiler).headless;
-
-  packages = lib.mapAttrs' (version: value: {
-    name = "papermc-${escapeVersion version}";
-    value = callPackage ./derivation.nix {
-      inherit (value) url version hash;
-      jre = getJavaVersion value.javaVersion;
-    };
-  }) versions;
-in
-lib.recurseIntoAttrs (
-  packages
-  // {
-    papermc = builtins.getAttr "papermc-${escapeVersion latestVersion}" packages;
-  }
-)
diff --git a/pkgs/games/papermc/derivation.nix b/pkgs/games/papermc/derivation.nix
deleted file mode 100644
index 78c46d0207f7..000000000000
--- a/pkgs/games/papermc/derivation.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  makeBinaryWrapper,
-  jre,
-  version,
-  hash,
-  url,
-  udev,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "papermc";
-  inherit version hash;
-
-  src = fetchurl {
-    inherit url hash;
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D $src $out/share/papermc/papermc.jar
-
-    makeWrapper ${lib.getExe jre} "$out/bin/minecraft-server" \
-      --append-flags "-jar $out/share/papermc/papermc.jar nogui" \
-      ${lib.optionalString stdenvNoCC.hostPlatform.isLinux "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ udev ]}"}
-
-    runHook postInstall
-  '';
-
-  nativeBuildInputs = [
-    makeBinaryWrapper
-  ];
-
-  dontUnpack = true;
-  preferLocalBuild = true;
-  allowSubstitutes = false;
-
-  passthru = {
-    updateScript = {
-      command = [ ./update.py ];
-      supportedFeatures = [ "commit" ];
-    };
-  };
-
-  meta = {
-    description = "High-performance Minecraft Server";
-    homepage = "https://papermc.io/";
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      aaronjanse
-      MayNiklas
-      wrench-exile-legacy
-    ];
-    mainProgram = "minecraft-server";
-  };
-})
diff --git a/pkgs/games/papermc/update.py b/pkgs/games/papermc/update.py
deleted file mode 100755
index ace0a6fb0469..000000000000
--- a/pkgs/games/papermc/update.py
+++ /dev/null
@@ -1,268 +0,0 @@
-#!/usr/bin/env nix-shell
-#! nix-shell -i python -p "python3.withPackages (ps: with ps; [ps.requests ])"
-
-import base64
-import json
-import os
-import re
-from pathlib import Path
-from typing import Any
-
-import requests
-
-HEADERS = {"User-Agent": "nixpkgs/1.0.0 https://github.com/nixos/nixpkgs"}
-
-
-class Version:
-    def __init__(self, name: str):
-        self.name: str = name
-        self.hash: str | None = None
-        self.build_number: int | None = None
-        self.url: str | None = None
-        self.java_version: int | None = None
-
-    @property
-    def full_name(self):
-        v_name = f"{self.name}-{self.build_number}"
-
-        # this will probably never happen because the download of a build with NoneType in URL would fail
-        if not self.name or not self.build_number:
-            print(f"Warning: version '{v_name}' contains NoneType!")
-
-        return v_name
-
-
-class VersionManager:
-    def __init__(self, base_url: str = "https://fill.papermc.io/v3/projects/paper"):
-        self.versions: list[Version] = []
-        self.base_url: str = base_url
-
-    def fetch_versions(self, not_before_minor_version: int = 18):
-        """
-        Fetch all versions after given minor release
-        """
-
-        url = f"{self.base_url}/versions"
-        response = requests.get(url, headers=HEADERS)
-
-        try:
-            response.raise_for_status()
-
-        except requests.exceptions.HTTPError as e:
-            print(e)
-            return
-
-        release_versions = response.json()["versions"]
-
-        for version_name in release_versions:
-            version_id = version_name["version"]["id"]
-
-            # we only want versions that are not pre-releases
-            if ("pre" in version_id) or ("rc" in version_id):
-                continue
-
-            # split version string, convert to list ot int
-            version_split = version_id.split(".")
-            version_split = list(map(int, version_split))
-
-            # check if version is higher than 1.<not_before_sub_version>
-            if (version_split[0] > 1) or (
-                version_split[0] == 1 and version_split[1] >= not_before_minor_version
-            ):
-                self.versions.append(Version(version_id))
-
-    def fetch_latest_version_builds(self):
-        """
-        Set latest build number to each version
-        """
-
-        for version in self.versions:
-            body = self.fetch_latest_build(version.name)
-
-            # the latest build from the api
-            latest_build = body["id"]
-            version.build_number = latest_build
-
-            version.java_version = self.fetch_java_version(version.name)
-
-            # Grab the url from the api
-            download_info = body["downloads"]["server:default"]
-            version.url = download_info["url"]
-
-            hex_hash = download_info["checksums"]["sha256"]
-            raw_bytes = bytes.fromhex(hex_hash)
-
-            base64_encoded = base64.b64encode(raw_bytes).decode("utf-8")
-
-            version.hash = f"sha256-{base64_encoded}"
-
-    def fetch_latest_build(self, name: str) -> dict[str, Any]:
-        url = f"{self.base_url}/versions/{name}/builds/latest"
-        response = requests.get(url, headers=HEADERS)
-
-        # check that we've got a good response
-        try:
-            response.raise_for_status()
-            return response.json()
-        except requests.exceptions.HTTPError as e:
-            print(e)
-            return {}
-
-    def fetch_java_version(self, name: str):
-        url = f"{self.base_url}/versions/{name}"
-        response = requests.get(url, headers=HEADERS)
-
-        # check that we've got a good response
-        try:
-            response.raise_for_status()
-            return response.json()["version"]["java"]["version"]["minimum"]
-        except requests.exceptions.HTTPError as e:
-            print(e)
-            return
-
-    def generate_version_hashes(self):
-        """
-        Fetch and set the hashes for all registered versions (versions are downloaded to memory)
-        """
-
-        print("Fetching version hashes")
-        for version in self.versions:
-            url = (
-                f"{self.base_url}/versions/{version.name}/builds/{version.build_number}"
-            )
-            response = requests.get(url, headers=HEADERS)
-
-            # check that we've got a good response
-            try:
-                response.raise_for_status()
-
-            except requests.exceptions.HTTPError as e:
-                print(e)
-                return
-
-    def versions_to_dict(self) -> dict[str, Any]:
-        return {
-            version.name: {
-                "hash": version.hash,
-                "version": version.full_name,
-                "url": version.url,
-                "javaVersion": version.java_version,
-            }
-            for version in self.versions
-        }
-
-    def generate_version_dict(self) -> dict[str, Any]:
-        self.fetch_versions()
-        self.fetch_latest_version_builds()
-        return self.versions_to_dict()
-
-    @staticmethod
-    def find_version_json() -> str:
-        """
-        Find the versions.json file in the same directory as this script
-        """
-        return os.path.join(
-            os.path.dirname(os.path.realpath(__file__)), "versions.json"
-        )
-
-
-def get_latest(servers: dict[str, Any]) -> str | None:
-    return max(
-        (v.get("version") for v in servers.values()),
-        key=lambda x: tuple(map(int, re.split("[\\.|-]", x))) if x is not None else (),
-    )
-
-
-def slugify(version: str) -> str:
-    return version.replace(".", "_")
-
-
-def generate_commit(
-    previous_servers: dict[str, Any],
-    servers: dict[str, Any],
-    versions_file: Path,
-) -> list[dict[str, str | list[str]]]:
-    actions = []
-    commit_body_lines = []
-
-    old_latest = get_latest(previous_servers)
-    new_latest = get_latest(servers)
-
-    for major_version, server in servers.items():
-        version = server.get("version")
-        previous_server = previous_servers.get(major_version)
-
-        if version is None:
-            continue
-
-        attribute = f"papermcServers.papermc-{slugify(major_version)}"
-
-        if not previous_server:
-            # this version didn't exist before
-            # check if its now the latest version
-            if version == new_latest:
-                action = f"{old_latest} -> {new_latest}"
-                attribute = "papermc"
-            else:
-                action = f"init {version}"
-
-        else:
-            previous_version = previous_server.get("version")
-            if previous_version == version:
-                continue
-
-            action = f"{previous_version} -> {version}"
-
-        actions.append(action)
-
-        commit_body_lines.append(f"{attribute}: {action}")
-
-    if not commit_body_lines:
-        return []
-
-    if len(actions) == 1:
-        commit_message = commit_body_lines[0]
-
-        # the body should only be the release notes to avoid repetition
-        # if the release notes don't exist this will be blank
-        commit_body = "\n".join(commit_body_lines[1:]).strip()
-    else:
-        detailed_message = f"papermc: {', '.join(actions)}"
-
-        commit_message = (
-            detailed_message
-            if len(detailed_message) <= 72
-            else "papermc: update multiple versions"
-        )
-
-    commit_body = "\n".join(commit_body_lines).strip()
-
-    commit_json = {
-        "attrPath": "papermcServers.papermc",
-        "files": [str(versions_file)],
-        "commitMessage": commit_message,
-    }
-
-    if commit_body:
-        commit_json["commitBody"] = commit_body
-
-    return [commit_json]
-
-
-if __name__ == "__main__":
-    versions_file = Path(__file__).parent / "versions.json"
-
-    with open(versions_file, "r") as f:
-        old_versions = json.load(f)
-
-    version_manager = VersionManager()
-
-    new_versions = version_manager.generate_version_dict()
-
-    commit_json = generate_commit(old_versions, new_versions, versions_file)
-
-    with open(versions_file, "w") as f:
-        json.dump(new_versions, f, indent=4)
-        f.write("\n")
-
-    print(json.dumps(commit_json))
diff --git a/pkgs/games/papermc/versions.json b/pkgs/games/papermc/versions.json
deleted file mode 100644
index 91b0369f0fca..000000000000
--- a/pkgs/games/papermc/versions.json
+++ /dev/null
@@ -1,176 +0,0 @@
-{
-    "26.3": {
-        "hash": "sha256-Ms9Kk1ReIYUlvEU2sBfGtdUIXSfUSdZCZqayO6TQy7k=",
-        "version": "26.3-143",
-        "url": "https://fill-data.papermc.io/v1/objects/32cf4a93545e218525bc4536b017c6b5d5085d27d449d64266a6b23ba4d0cbb9/paper-26.3-143.jar",
-        "javaVersion": 25
-    },
-    "26.2": {
-        "hash": "sha256-sdj2v6G2EB+o6Ue1MEHLO99VQOe4O2VHyhm6ft7+sIM=",
-        "version": "26.2-129",
-        "url": "https://fill-data.papermc.io/v1/objects/b1d8f6bfa1b6101fa8e947b53041cb3bdf5540e7b83b6547ca19ba7edefeb083/paper-26.2-129.jar",
-        "javaVersion": 25
-    },
-    "26.1.2": {
-        "hash": "sha256-HXCx2rnPSm3mFSCaU286RaIYYkAlPEKCE84hiKuV5fc=",
-        "version": "26.1.2-74",
-        "url": "https://fill-data.papermc.io/v1/objects/1d70b1dab9cf4a6de615209a536f3a45a2186240253c428213ce2188ab95e5f7/paper-26.1.2-74.jar",
-        "javaVersion": 25
-    },
-    "26.1.1": {
-        "hash": "sha256-Q9CO1Sx69On3J2kSJQGlwV+Zx6zgxCij7vBA/T9v28U=",
-        "version": "26.1.1-29",
-        "url": "https://fill-data.papermc.io/v1/objects/43d08ed52c7af4e9f72769122501a5c15f99c7ace0c428a3eef040fd3f6fdbc5/paper-26.1.1-29.jar",
-        "javaVersion": 25
-    },
-    "1.21.11": {
-        "hash": "sha256-X/70Ze7rXyo8I6JEGdl8Ua/X27SSP/Qt+aP1i7ocz7o=",
-        "version": "1.21.11-132",
-        "url": "https://fill-data.papermc.io/v1/objects/5ffef465eeeb5f2a3c23a24419d97c51afd7dbb4923ff42df9a3f58bba1ccfba/paper-1.21.11-132.jar",
-        "javaVersion": 21
-    },
-    "1.21.10": {
-        "hash": "sha256-FYcD91om+ELqZWs9xtdb89HsF2uXosNjhNC4Czhxr1M=",
-        "version": "1.21.10-130",
-        "url": "https://fill-data.papermc.io/v1/objects/158703f75a26f842ea656b3dc6d75bf3d1ec176b97a2c36384d0b80b3871af53/paper-1.21.10-130.jar",
-        "javaVersion": 21
-    },
-    "1.21.9": {
-        "hash": "sha256-rsAC53x1ZuSUlP3wVDC5YHj/0ddDDmUtTzOP75UeehA=",
-        "version": "1.21.9-59",
-        "url": "https://fill-data.papermc.io/v1/objects/aec002e77c7566e49494fdf05430b96078ffd1d7430e652d4f338fef951e7a10/paper-1.21.9-59.jar",
-        "javaVersion": 21
-    },
-    "1.21.8": {
-        "hash": "sha256-jefFLDsCQDUD0W+sWAA/Hv733XoCVnhoQ5J/qS7lfx4=",
-        "version": "1.21.8-60",
-        "url": "https://fill-data.papermc.io/v1/objects/8de7c52c3b02403503d16fac58003f1efef7dd7a0256786843927fa92ee57f1e/paper-1.21.8-60.jar",
-        "javaVersion": 21
-    },
-    "1.21.7": {
-        "hash": "sha256-g4OBiGmcsoN+VbiQ+xodOa0HEChe1jP7+fwU6fR84Hg=",
-        "version": "1.21.7-32",
-        "url": "https://fill-data.papermc.io/v1/objects/83838188699cb2837e55b890fb1a1d39ad0710285ed633fbf9fc14e9f47ce078/paper-1.21.7-32.jar",
-        "javaVersion": 21
-    },
-    "1.21.6": {
-        "hash": "sha256-NeLfpms0kbnS8LsDNnn6WsoeH98JfnoGqAzor+2lwhQ=",
-        "version": "1.21.6-48",
-        "url": "https://fill-data.papermc.io/v1/objects/35e2dfa66b3491b9d2f0bb033679fa5aca1e1fdf097e7a06a80ce8afeda5c214/paper-1.21.6-48.jar",
-        "javaVersion": 21
-    },
-    "1.21.5": {
-        "hash": "sha256-KuauIq30F2mXRuD4n8LvbLbuBQpfZgjO5Y8FNdYLUJ4=",
-        "version": "1.21.5-114",
-        "url": "https://fill-data.papermc.io/v1/objects/2ae6ae22adf417699746e0f89fc2ef6cb6ee050a5f6608cee58f0535d60b509e/paper-1.21.5-114.jar",
-        "javaVersion": 21
-    },
-    "1.21.4": {
-        "hash": "sha256-XuT1QvYooUxkRBCwjJTqQudy700p/pKXNja2gT1Or/w=",
-        "version": "1.21.4-232",
-        "url": "https://fill-data.papermc.io/v1/objects/5ee4f542f628a14c644410b08c94ea42e772ef4d29fe92973636b6813d4eaffc/paper-1.21.4-232.jar",
-        "javaVersion": 21
-    },
-    "1.21.3": {
-        "hash": "sha256-h+lz4dM46Gnn/bxLj63BV517sCRqDgz25XAKzmyLwX4=",
-        "version": "1.21.3-83",
-        "url": "https://fill-data.papermc.io/v1/objects/87e973e1d338e869e7fdbc4b8fadc1579d7bb0246a0e0cf6e5700ace6c8bc17e/paper-1.21.3-83.jar",
-        "javaVersion": 21
-    },
-    "1.21.1": {
-        "hash": "sha256-Ob2MALnhjekdyr08w9z6UyhoWlO3GHovYygMIuLSh7k=",
-        "version": "1.21.1-133",
-        "url": "https://fill-data.papermc.io/v1/objects/39bd8c00b9e18de91dcabd3cc3dcfa5328685a53b7187a2f63280c22e2d287b9/paper-1.21.1-133.jar",
-        "javaVersion": 21
-    },
-    "1.21": {
-        "hash": "sha256-q5uxr8POppeKDAPOhEiqZU/oqcTd3zQefL2hsO2qc/U=",
-        "version": "1.21-130",
-        "url": "https://fill-data.papermc.io/v1/objects/ab9bb1afc3cea6978a0c03ce8448aa654fe8a9c4dddf341e7cbda1b0edaa73f5/paper-1.21-130.jar",
-        "javaVersion": 21
-    },
-    "1.20.6": {
-        "hash": "sha256-SwEfWttfbHIAdoaiIxdPzoLzGutLNPr0ZSq8hAtH5kA=",
-        "version": "1.20.6-151",
-        "url": "https://fill-data.papermc.io/v1/objects/4b011f5adb5f6c72007686a223174fce82f31aeb4b34faf4652abc840b47e640/paper-1.20.6-151.jar",
-        "javaVersion": 21
-    },
-    "1.20.5": {
-        "hash": "sha256-PNfaL435LggqUBo5xnSqs8A0Pt0Xm4b1usyuv8mXQTI=",
-        "version": "1.20.5-22",
-        "url": "https://fill-data.papermc.io/v1/objects/3cd7da2f8df92e082a501a39c674aab3c0343edd179b86f5baccaebfc9974132/paper-1.20.5-22.jar",
-        "javaVersion": 21
-    },
-    "1.20.4": {
-        "hash": "sha256-yr7TrnfPVd66fH2HIryc/V6ZEgHCEWZfkmVhbZ/lx3s=",
-        "version": "1.20.4-499",
-        "url": "https://fill-data.papermc.io/v1/objects/cabed3ae77cf55deba7c7d8722bc9cfd5e991201c211665f9265616d9fe5c77b/paper-1.20.4-499.jar",
-        "javaVersion": 17
-    },
-    "1.20.2": {
-        "hash": "sha256-ujQKg1rEC4Vjqn7aHNZHmhGnYjQJyJosNc2ddJDtF6c=",
-        "version": "1.20.2-318",
-        "url": "https://fill-data.papermc.io/v1/objects/ba340a835ac40b8563aa7eda1cd6479a11a7623409c89a2c35cd9d7490ed17a7/paper-1.20.2-318.jar",
-        "javaVersion": 17
-    },
-    "1.20.1": {
-        "hash": "sha256-I0qbMgmBAMb8EWZk1k42zNtYtbZJrw+AvMywiwJV6uo=",
-        "version": "1.20.1-196",
-        "url": "https://fill-data.papermc.io/v1/objects/234a9b32098100c6fc116664d64e36ccdb58b5b649af0f80bcccb08b0255eaea/paper-1.20.1-196.jar",
-        "javaVersion": 17
-    },
-    "1.20": {
-        "hash": "sha256-HkzPwFmfSR7m/uRFXTciMyrF14WE/M1Vy7O1HhFQRQU=",
-        "version": "1.20-17",
-        "url": "https://fill-data.papermc.io/v1/objects/1e4ccfc0599f491ee6fee4455d3722332ac5d78584fccd55cbb3b51e11504505/paper-1.20-17.jar",
-        "javaVersion": 17
-    },
-    "1.19.4": {
-        "hash": "sha256-5YfXjLo+me+MS8JM8gzDvbvonjOwtXIHBEavTra+XM8=",
-        "version": "1.19.4-550",
-        "url": "https://fill-data.papermc.io/v1/objects/e587d78cba3e99ef8c4bc24cf20cc3bdbbe89e33b0b572070446af4eb6be5ccf/paper-1.19.4-550.jar",
-        "javaVersion": 17
-    },
-    "1.19.3": {
-        "hash": "sha256-MAfyxjjV8E7TK2raozBT/jY0zPp0NFyD0+pJgtONtdw=",
-        "version": "1.19.3-448",
-        "url": "https://fill-data.papermc.io/v1/objects/3007f2c638d5f04ed32b6adaa33053fe3634ccfa74345c83d3ea4982d38db5dc/paper-1.19.3-448.jar",
-        "javaVersion": 17
-    },
-    "1.19.2": {
-        "hash": "sha256-LrXHRZ7JS83Fl+1xHVSaOrSw/aE+QSoHkqGgabWQOGQ=",
-        "version": "1.19.2-307",
-        "url": "https://fill-data.papermc.io/v1/objects/2eb5c7459ec94bcdc597ed711d549a3ab4b0fda13e412a0792a1a069b5903864/paper-1.19.2-307.jar",
-        "javaVersion": 17
-    },
-    "1.19.1": {
-        "hash": "sha256-Wv4jofreksVHEk+odLx9kI+mdvSfCYefqHYiS2Lp1Rs=",
-        "version": "1.19.1-111",
-        "url": "https://fill-data.papermc.io/v1/objects/5afe23a1fade92c547124fa874bc7d908fa676f49f09879fa876224b62e9d51b/paper-1.19.1-111.jar",
-        "javaVersion": 17
-    },
-    "1.19": {
-        "hash": "sha256-DTnKzFGneysHHhzoYvy/C0pL1mjMfosxNZjYT6Cfq6w=",
-        "version": "1.19-81",
-        "url": "https://fill-data.papermc.io/v1/objects/0d39cacc51a77b2b071e1ce862fcbf0b4a4bd668cc7e8b313598d84fa09fabac/paper-1.19-81.jar",
-        "javaVersion": 17
-    },
-    "1.18.2": {
-        "hash": "sha256-BXjxj01jK0lLRo7FaztBS1tW/qCH7n05z23N9MnQHwU=",
-        "version": "1.18.2-388",
-        "url": "https://fill-data.papermc.io/v1/objects/0578f18f4d632b494b468ec56b3b414b5b56fea087ee7d39cf6dcdf4c9d01f05/paper-1.18.2-388.jar",
-        "javaVersion": 17
-    },
-    "1.18.1": {
-        "hash": "sha256-qUkXpEcsLLyZB6FcZmu7eE+V7Ne1PHe8CP5xED5Uh/U=",
-        "version": "1.18.1-216",
-        "url": "https://fill-data.papermc.io/v1/objects/a94917a4472c2cbc9907a15c666bbb784f95ecd7b53c77bc08fe71103e5487f5/paper-1.18.1-216.jar",
-        "javaVersion": 17
-    },
-    "1.18": {
-        "hash": "sha256-PJlfINrk5OIdVVT6yVegqKXIW9W/NJFfrEtPFuDvEBs=",
-        "version": "1.18-66",
-        "url": "https://fill-data.papermc.io/v1/objects/3c995f20dae4e4e21d5554fac957a0a8a5c85bd5bf34915fac4b4f16e0ef101b/paper-1.18-66.jar",
-        "javaVersion": 17
-    }
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 29453644aeb6..e3446ff413b3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9778,9 +9778,7 @@ with pkgs;
 
   openraPackages = recurseIntoAttrs (callPackage ../by-name/op/openra/engines { });
 
-  papermcServers = callPackages ../games/papermc { };
-
-  papermc = papermcServers.papermc;
+  papermcServers = callPackage ../by-name/pa/papermc/versions.nix { };
 
   pokerth-server = pokerth.override { target = "server"; };
 
