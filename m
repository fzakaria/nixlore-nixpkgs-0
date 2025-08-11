From: "threadexio" <pzarganitis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] fabric-servers: init at 1.14-1.21.8
Date: Mon, 11 Aug 2025 13:31:41 +0000
Message-ID: <432803.patch.c025c781fec9@nixpkgs.nixlore.dev>
In-Reply-To: <432803@nixpkgs.nixlore.dev>
References: <432803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432803/commits/c025c781fec99256ebe13d12382c0c3d13d65be5
X-GitHub-Login: threadexio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/fabric-servers/default.nix    |  23 +++
 pkgs/games/fabric-servers/derivation.nix |  59 +++++++
 pkgs/games/fabric-servers/update.py      |  75 +++++++++
 pkgs/games/fabric-servers/versions.json  | 202 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |   2 +
 5 files changed, 361 insertions(+)
 create mode 100644 pkgs/games/fabric-servers/default.nix
 create mode 100644 pkgs/games/fabric-servers/derivation.nix
 create mode 100755 pkgs/games/fabric-servers/update.py
 create mode 100644 pkgs/games/fabric-servers/versions.json

diff --git a/pkgs/games/fabric-servers/default.nix b/pkgs/games/fabric-servers/default.nix
new file mode 100644
index 000000000000..03036ca4240c
--- /dev/null
+++ b/pkgs/games/fabric-servers/default.nix
@@ -0,0 +1,23 @@
+{
+  callPackage,
+  lib,
+}:
+let
+  older = a: b: lib.versionOlder a.version b.version;
+  escapeVersion = builtins.replaceStrings [ "." ] [ "_" ];
+
+  versions = builtins.sort older (lib.importJSON ./versions.json);
+  latest = lib.last versions;
+
+  versions' = lib.listToAttrs (
+    map (x: lib.nameValuePair "fabric-${escapeVersion x.version}" x) versions
+  );
+
+  packages = lib.mapAttrs (_: callPackage ./derivation.nix) versions';
+in
+lib.recurseIntoAttrs (
+  packages
+  // {
+    fabric = packages."fabric-${escapeVersion latest.version}";
+  }
+)
diff --git a/pkgs/games/fabric-servers/derivation.nix b/pkgs/games/fabric-servers/derivation.nix
new file mode 100644
index 000000000000..e258c640170a
--- /dev/null
+++ b/pkgs/games/fabric-servers/derivation.nix
@@ -0,0 +1,59 @@
+{
+  stdenvNoCC,
+  fetchurl,
+  makeWrapper,
+  lib,
+
+  jre,
+  udev,
+
+  version,
+  url,
+  hash,
+}:
+
+stdenvNoCC.mkDerivation (final: {
+  pname = "fabric-server";
+  inherit version;
+
+  src = fetchurl {
+    pname = "fabric-jar";
+    inherit (final) version;
+
+    inherit url hash;
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 $src $out/lib/fabric/server.jar
+
+    makeWrapper ${lib.getExe jre} "$out/bin/minecraft-server" \
+      --append-flags "-jar $out/lib/fabric/server.jar nogui" \
+      ${lib.optionalString stdenvNoCC.hostPlatform.isLinux "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ udev ]}"}
+
+    runHook postInstall
+  '';
+
+  preferLocalBuild = true;
+
+  passthru = {
+    updateScript = ./update.py;
+  };
+
+  meta = {
+    description = "Modular, lightweight mod loader for Minecraft";
+    homepage = "https://fabricmc.net";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.asl20;
+    inherit (jre.meta) platforms;
+    maintainers = with lib.maintainers; [
+      threadexio
+    ];
+    mainProgram = "minecraft-server";
+  };
+})
diff --git a/pkgs/games/fabric-servers/update.py b/pkgs/games/fabric-servers/update.py
new file mode 100755
index 000000000000..56221184a6da
--- /dev/null
+++ b/pkgs/games/fabric-servers/update.py
@@ -0,0 +1,75 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i python3 -p 'python3.withPackages (p: [p.requests])'
+
+from pathlib import Path
+from typing import *
+import requests
+import hashlib
+import base64
+import json
+
+URL = "https://meta.fabricmc.net"
+
+HEADERS = {
+    "User-Agent": "nixpkgs/update.py",
+    "Accept": "application/json"
+}
+
+def b64e(x) -> str:
+    return base64.b64encode(x).decode("ascii")
+
+def get(url: str, /, headers={}, **kwargs) -> Any:
+    r = requests.get(url, headers=HEADERS | headers, **kwargs)
+    r.raise_for_status()
+    return r.json()
+
+def hashurl(url: str, /, headers={}, **kwargs) -> str:
+    STREAM_BLOCK_SIZE = 4096
+
+    r = requests.get(url, stream=True, headers=HEADERS | headers, **kwargs)
+    r.raise_for_status()
+
+    hash = hashlib.sha256()
+    for x in r.iter_content(STREAM_BLOCK_SIZE):
+        hash.update(x)
+
+    digest = hash.digest()
+
+    return f"sha256-{b64e(digest)}"
+
+def generate() -> List[Dict]:
+    gameVersions = get(f"{URL}/v2/versions/game")
+    gameVersions = filter(lambda x: x["stable"], gameVersions)
+    gameVersions = map(lambda x: x["version"], gameVersions)
+
+    loaderVersions = get(f"{URL}/v2/versions/loader")
+    loaderVersions = filter(lambda x: x["stable"], loaderVersions)
+    loaderVersions = map(lambda x: x["version"], loaderVersions)
+
+    # Always use the latest loader.
+    loaderVersion = next(loaderVersions)
+
+    installerVersions = get(f"{URL}/v2/versions/installer")
+    installerVersions = filter(lambda x: x["stable"], installerVersions)
+    installerVersions = map(lambda x: x["version"], installerVersions)
+
+    # Always use the latest installer.
+    installerVersion = next(installerVersions)
+
+    def version(gameVersion) -> Dict:
+        print(gameVersion)
+        url = f"{URL}/v2/versions/loader/{gameVersion}/{loaderVersion}/{installerVersion}/server/jar"
+
+        return {
+            "version": gameVersion,
+            "url": url,
+            "hash": hashurl(url)
+        }
+
+    versions = map(version, gameVersions)
+    return list(versions)
+
+if __name__ == "__main__":
+    with open(Path(__file__).parent / "versions.json", "w") as f:
+        json.dump(generate(), f, indent=2)
+        f.write("\n")
diff --git a/pkgs/games/fabric-servers/versions.json b/pkgs/games/fabric-servers/versions.json
new file mode 100644
index 000000000000..c16be577f305
--- /dev/null
+++ b/pkgs/games/fabric-servers/versions.json
@@ -0,0 +1,202 @@
+[
+  {
+    "version": "1.21.8",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.21.8/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-gPZubbZF6/qx+nDxeCguKkGyAsnzSKC860lnwN0sdSI="
+  },
+  {
+    "version": "1.21.7",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.21.7/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-cRUWJaLb6n4oQ9hymZrunxW7DvZC0rtMvoAbFo5TntE="
+  },
+  {
+    "version": "1.21.6",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.21.6/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-vZv9Rb710CZNpq6qeWne5TwQnj2cyUS3pOns/qO/F5w="
+  },
+  {
+    "version": "1.21.5",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.21.5/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-YzND6Pwi1ikIybi4iX99SYF9+ScJ6cyyauWcy+CHhvQ="
+  },
+  {
+    "version": "1.21.4",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.21.4/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-rdgGZYcv4WilffrjI6xq7hHohdnNl/rumuBabx9lsBA="
+  },
+  {
+    "version": "1.21.3",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.21.3/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-uqbovmtGNdyxBXVhCD36x/AjqgxQNIAwrwAS+t0aCWs="
+  },
+  {
+    "version": "1.21.2",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.21.2/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-z1JgJP+Q8kjtMccUulWjek2K6VH4JZ+O0W7EBIunEqA="
+  },
+  {
+    "version": "1.21.1",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.21.1/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-8+qAIjSLXtz/AQI8THugssuwMyMx5j9SS+jrORzBaRw="
+  },
+  {
+    "version": "1.21",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.21/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-LKiWn+UJiHHRmiWwMS1ryzHGZj261F4aVhL2BJmiw/Q="
+  },
+  {
+    "version": "1.20.6",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.20.6/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-2X0yr1KNrkTvZ2xZcr/UvksQa3tCn6GgGsyJxl9LWME="
+  },
+  {
+    "version": "1.20.5",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.20.5/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-uZndEmP8mywzyXADaw+05RSoSQhcQT4RAdd7tQaIO+o="
+  },
+  {
+    "version": "1.20.4",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.20.4/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-a953nLBecHYsoocERHNxr6eV/8e7VpwIiQ/MzNdqlKo="
+  },
+  {
+    "version": "1.20.3",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.20.3/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-7Ea7FgzGJzjoe7LmKqY92ByGBqM7cI1J95Ou6PE0S7A="
+  },
+  {
+    "version": "1.20.2",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.20.2/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-0OA16Uf3hwF7g0PzHIwj+7tNTel579tgJgzVVSwRfqM="
+  },
+  {
+    "version": "1.20.1",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.20.1/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-NkKrvv2pYS3zmRvrg+QKVySnzsxeEya0vRzaiIvco5o="
+  },
+  {
+    "version": "1.20",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.20/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-CPqr8/IcjsffaQ1lNsMWAXznKkc3PyNqmOTF15S4zdA="
+  },
+  {
+    "version": "1.19.4",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.19.4/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-rHQU3YLoX17kFUqUE3PxtzC79X/htz3G9uYglpRAqp8="
+  },
+  {
+    "version": "1.19.3",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.19.3/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-IimkCaaMUPZElc0V7TT4ySrEzlLJ3ZxYwgOeXRIHrW4="
+  },
+  {
+    "version": "1.19.2",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.19.2/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-4V0pbQtPoVG09lxHPjugPtNITMhQDKR/FHtvANAuZe0="
+  },
+  {
+    "version": "1.19.1",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.19.1/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-yj/S5+mtMl5oszHcn0yO6V9TWuAQWkd7HbTRkDXNBXI="
+  },
+  {
+    "version": "1.19",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.19/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-kvPgZ9iY1u/RxUqB0fEalIB7N73NpyvzQ1HM1GfCZOc="
+  },
+  {
+    "version": "1.18.2",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.18.2/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-css3QD98t7ZAlCqIQIuhANotv8I2DMeex8nDKdDj1+E="
+  },
+  {
+    "version": "1.18.1",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.18.1/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-lgO40oIC1sYWP6H0ygeGWDeIPhfvJ7oWrvjv9NzzmxQ="
+  },
+  {
+    "version": "1.18",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.18/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-10AhozBcLtHUdrw7Z2nAbBpANB/WB4/2yW/3CExoAfU="
+  },
+  {
+    "version": "1.17.1",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.17.1/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-2jXPqC/gXhU32DXHDrkc5vCr87uiepWisuPILoPYQ/8="
+  },
+  {
+    "version": "1.17",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.17/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-vTRkd27FQ7350BO8APkArblgmexg9baOmpsFiI+T998="
+  },
+  {
+    "version": "1.16.5",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.16.5/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-JKbR8Do1GJGI5lL86EWYj1EZGJ+cN7UBk9H4B7kK2nM="
+  },
+  {
+    "version": "1.16.4",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.16.4/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-A9wL6O+8+ZJ3/Rf2V4quFS3uSX5m99r51bsPHJihlT4="
+  },
+  {
+    "version": "1.16.3",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.16.3/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-FktdZ6V7YeGbNSWNyffkbxpvzjKa9kaKwJEiorU51Yo="
+  },
+  {
+    "version": "1.16.2",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.16.2/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-mQ8x3NmIUBtjPEopqLDq7+O3hAOBYsEfY6zmzlKoY7s="
+  },
+  {
+    "version": "1.16.1",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.16.1/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-ND9opie0CQBF40c68RefVo8MfPplPkaoDNMzBd/YPHY="
+  },
+  {
+    "version": "1.16",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.16/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-dmyWDMY98QeOAl4uLf8hyIPjFZ0tbHA/xEzw8Tn3J6s="
+  },
+  {
+    "version": "1.15.2",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.15.2/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-hZsk2QXsGqe1Bj+rgW2GvHQWjVGHdRECFMWdP+f1/uM="
+  },
+  {
+    "version": "1.15.1",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.15.1/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-UbQIN/lW5tj/vYaD4Cfp1rW7FbvSrpAiWLDETYLQytU="
+  },
+  {
+    "version": "1.15",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.15/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-VxEbFbbd4+KMplSxJqlqY2HxLBS8S3Q7DGAFyKlCfTE="
+  },
+  {
+    "version": "1.14.4",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.14.4/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-3XcfiP42/6c30azOAYdMOPTCH+T1ez7HQydDFGXvOMw="
+  },
+  {
+    "version": "1.14.3",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.14.3/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-o3XFcUqaQfOoYFZU3QiyEoJVpPa6cSfgbsYkBvjYbVc="
+  },
+  {
+    "version": "1.14.2",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.14.2/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-vGhsq7IJb5D5Qx1pU3j/0Bn6hP6FEwry1KkO3RKf9MQ="
+  },
+  {
+    "version": "1.14.1",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.14.1/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-cVJt35ydfx/kMsgZ2JmKc93kG+OneUhrmhS3Et+YkR4="
+  },
+  {
+    "version": "1.14",
+    "url": "https://meta.fabricmc.net/v2/versions/loader/1.14/0.17.2/1.1.0/server/jar",
+    "hash": "sha256-YR5/pPiQxm62u6xF5HE6u/xTKj7cImASn13rB6XRd4k="
+  }
+]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 325ae8a848eb..b896e9edb4ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14101,6 +14101,8 @@ with pkgs;
   minecraftServers = import ../games/minecraft-servers { inherit callPackage lib javaPackages; };
   minecraft-server = minecraftServers.vanilla; # backwards compatibility
 
+  fabricServers = import ../games/fabric-servers { inherit callPackage lib; };
+
   luanti-client = luanti.override { buildServer = false; };
   luanti-server = luanti.override { buildClient = false; };
 
