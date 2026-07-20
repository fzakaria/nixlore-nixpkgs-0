From: "NONPLAYT" <nonplay@bxteam.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] divinemc: init at 26.2
Date: Mon, 20 Jul 2026 17:06:15 +0000
Message-ID: <543912.patch.f83298ce19f2@nixpkgs.nixlore.dev>
In-Reply-To: <543912@nixpkgs.nixlore.dev>
References: <543912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543912/commits/f83298ce19f26b949b669775b61c390091d2174e
X-GitHub-Login: NONPLAYT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/divinemc/generic.nix   |  82 ++++++++++++++++
 pkgs/by-name/di/divinemc/package.nix   |   9 ++
 pkgs/by-name/di/divinemc/update.py     |  90 +++++++++++++++++
 pkgs/by-name/di/divinemc/versions.json | 131 +++++++++++++++++++++++++
 pkgs/by-name/di/divinemc/versions.nix  |  16 +++
 pkgs/top-level/all-packages.nix        |   2 +
 6 files changed, 330 insertions(+)
 create mode 100644 pkgs/by-name/di/divinemc/generic.nix
 create mode 100644 pkgs/by-name/di/divinemc/package.nix
 create mode 100755 pkgs/by-name/di/divinemc/update.py
 create mode 100644 pkgs/by-name/di/divinemc/versions.json
 create mode 100644 pkgs/by-name/di/divinemc/versions.nix

diff --git a/pkgs/by-name/di/divinemc/generic.nix b/pkgs/by-name/di/divinemc/generic.nix
new file mode 100644
index 000000000000..71ae4b14aca7
--- /dev/null
+++ b/pkgs/by-name/di/divinemc/generic.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  makeBinaryWrapper,
+  jdk17_headless,
+  jdk21_headless,
+  jdk25_headless,
+  udev,
+  nixosTests,
+  version,
+  build,
+  channel,
+  java,
+  url,
+  hash,
+}:
+
+let
+  jdksByVersion = {
+    "17" = jdk17_headless;
+    "21" = jdk21_headless;
+    "25" = jdk25_headless;
+  };
+  available = lib.sort lib.lessThan (map lib.toInt (builtins.attrNames jdksByVersion));
+  minimum = if java == null then lib.head available else java;
+  chosen = lib.findFirst (v: v >= minimum) (lib.last available) available;
+  jre = jdksByVersion.${toString chosen};
+in
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "divinemc";
+  inherit version;
+
+  src = fetchurl { inherit url hash; };
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  dontUnpack = true;
+  preferLocalBuild = true;
+  allowSubstitutes = false;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D $src $out/share/divinemc/divinemc.jar
+
+    makeWrapper ${lib.getExe jre} "$out/bin/minecraft-server" \
+      --append-flags "-jar $out/share/divinemc/divinemc.jar nogui" \
+      ${lib.optionalString stdenvNoCC.hostPlatform.isLinux "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ udev ]}"}
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit build channel;
+    javaVersion = chosen;
+    updateScript = {
+      command = [ ./update.py ];
+      attrPath = "divinemc";
+      supportedFeatures = [ "commit" ];
+    };
+    tests = { inherit (nixosTests) minecraft-server; };
+  };
+
+  meta = {
+    description = "Multi-functional fork of Purpur focused on flexibility and optimization (Minecraft ${version})";
+    homepage = "https://github.com/BX-Team/DivineMC";
+    changelog = "https://bxteam.org/downloads/divinemc";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      nonplay
+      wiyba
+    ];
+    mainProgram = "minecraft-server";
+  };
+})
diff --git a/pkgs/by-name/di/divinemc/package.nix b/pkgs/by-name/di/divinemc/package.nix
new file mode 100644
index 000000000000..8146ddf5715a
--- /dev/null
+++ b/pkgs/by-name/di/divinemc/package.nix
@@ -0,0 +1,9 @@
+{
+  lib,
+  callPackage,
+}:
+
+let
+  data = lib.importJSON ./versions.json;
+in
+callPackage ./generic.nix ({ version = data.latest; } // data.versions.${data.latest})
diff --git a/pkgs/by-name/di/divinemc/update.py b/pkgs/by-name/di/divinemc/update.py
new file mode 100755
index 000000000000..bce352ad374d
--- /dev/null
+++ b/pkgs/by-name/di/divinemc/update.py
@@ -0,0 +1,90 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i python3 -p python3
+
+"""Regenerate versions.json for divinemc.
+
+DivineMC is distributed through the BX Team API, which already exposes a
+direct download URL and the SHA-256 checksum for every build, plus the minimum
+Java version each Minecraft version requires. That means we never have to
+download a jar to hash it and we can pick the right
+JRE per version automatically. This script only reshapes that metadata into the
+SRI form Nix wants.
+"""
+
+import base64
+import json
+import os
+import sys
+import urllib.request
+
+API = "https://api.bxteam.org/v1"
+PROJECT = "divinemc"
+
+
+def fetch(path: str):
+    request = urllib.request.Request(f"{API}{path}", headers={"User-Agent": "nixpkgs-divinemc-updater"})
+    with urllib.request.urlopen(request, timeout=30) as response:
+        return json.load(response)
+
+
+def to_sri(hex_digest: str) -> str:
+    """Convert a hex SHA-256 (as served by the API) to an SRI hash."""
+    return "sha256-" + base64.b64encode(bytes.fromhex(hex_digest)).decode()
+
+
+def build_version(summary: dict) -> dict:
+    version = summary["version"]
+    build = fetch(f"/builds/{PROJECT}/{version}/latest")
+    application = build["downloads"]["application"]
+
+    return {
+        "build": build["build"],
+        "channel": build["channel"],
+        "java": summary["java_min"],
+        "url": application["url"],
+        "hash": to_sri(application["sha256"]),
+    }
+
+
+def main() -> None:
+    latest = fetch(f"/projects/{PROJECT}")["latest"]
+
+    versions = {}
+    for summary in fetch(f"/builds/{PROJECT}"):
+        if summary["latest_build"] is None:
+            continue
+        print(f"fetching {summary['version']} ...", file=sys.stderr)
+        versions[summary["version"]] = build_version(summary)
+
+    out = {"latest": latest, "versions": versions}
+
+    target = os.path.join(os.path.dirname(os.path.realpath(__file__)), "versions.json")
+    with open(target) as handle:
+        old = json.load(handle)
+
+    # `supportedFeatures = [ "commit" ]` requires the list of commits to create on
+    # stdout, so everything else this script says has to go to stderr.
+    if old == out:
+        print("[]")
+        return
+
+    with open(target, "w") as handle:
+        json.dump(out, handle, indent=2)
+        handle.write("\n")
+
+    print(f"wrote {len(versions)} versions to {target}", file=sys.stderr)
+
+    commit = {
+        "attrPath": "divinemc",
+        "oldVersion": old["latest"],
+        "newVersion": latest,
+        "files": [target],
+    }
+    if old["latest"] == latest:
+        commit["commitMessage"] = "divinemc: update builds"
+
+    print(json.dumps([commit]))
+
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/by-name/di/divinemc/versions.json b/pkgs/by-name/di/divinemc/versions.json
new file mode 100644
index 000000000000..abc65f027dce
--- /dev/null
+++ b/pkgs/by-name/di/divinemc/versions.json
@@ -0,0 +1,131 @@
+{
+  "latest": "26.2",
+  "versions": {
+    "26.3": {
+      "build": 2,
+      "channel": "beta",
+      "java": 25,
+      "url": "https://files.bxteam.org/divinemc/versions/26.3/2/divinemc-26.3-2.jar",
+      "hash": "sha256-7/yeh7luE5/OvfhhjXirFz/rAXy+vnn4IT5CLIZ6yfU="
+    },
+    "26.2": {
+      "build": 16,
+      "channel": "stable",
+      "java": 25,
+      "url": "https://files.bxteam.org/divinemc/versions/26.2/16/divinemc-26.2-16.jar",
+      "hash": "sha256-9OLS0FhIurIKQ0j0jI2sIpgmWEwfV2ZeWIOlbtyE9y8="
+    },
+    "26.1.2": {
+      "build": 15,
+      "channel": "stable",
+      "java": 25,
+      "url": "https://files.bxteam.org/divinemc/versions/26.1.2/15/divinemc-26.1.2-15.jar",
+      "hash": "sha256-gnkplQ4Jv030Dm7i1rCAvxeSkL66EQm4MYKi23NVi20="
+    },
+    "1.21.11": {
+      "build": 30,
+      "channel": "stable",
+      "java": 21,
+      "url": "https://files.bxteam.org/divinemc/versions/1.21.11/30/divinemc-1.21.11-30.jar",
+      "hash": "sha256-UF9q/WnvK1VZd9v6fDfqEJiFEVMcjKG94bNbiLMkH3k="
+    },
+    "1.21.10": {
+      "build": 29,
+      "channel": "stable",
+      "java": 21,
+      "url": "https://files.bxteam.org/divinemc/versions/1.21.10/29/divinemc-1.21.10-29.jar",
+      "hash": "sha256-autdMD3oOQ1GfV5fA+9I8Nl4zIKAhDSK/lJGu6VdTYc="
+    },
+    "1.21.8": {
+      "build": 33,
+      "channel": "stable",
+      "java": 21,
+      "url": "https://files.bxteam.org/divinemc/versions/1.21.8/33/divinemc-1.21.8-33.jar",
+      "hash": "sha256-Egt2dwEJFTgH8sUwHWAvYBqbm3Y5/oean+x/4K5g70s="
+    },
+    "1.21.7": {
+      "build": 11,
+      "channel": "stable",
+      "java": 21,
+      "url": "https://files.bxteam.org/divinemc/versions/1.21.7/11/divinemc-1.21.7-11.jar",
+      "hash": "sha256-ZXL3JcDaZY05ZEfUSZLagYu05ghebbSbbrcUeInnywY="
+    },
+    "1.21.6": {
+      "build": 9,
+      "channel": "stable",
+      "java": 21,
+      "url": "https://files.bxteam.org/divinemc/versions/1.21.6/9/divinemc-1.21.6-9.jar",
+      "hash": "sha256-Q+9erABlnLbLHMn03WQ4GY/Fjyij96ljYoWktHJPXgI="
+    },
+    "1.21.5": {
+      "build": 26,
+      "channel": "stable",
+      "java": 21,
+      "url": "https://files.bxteam.org/divinemc/versions/1.21.5/26/divinemc-1.21.5-26.jar",
+      "hash": "sha256-J1R+zI85Stv3mc951vV4/QNKSCPMeJbcXMLavZCfsoM="
+    },
+    "1.21.4": {
+      "build": 476,
+      "channel": "stable",
+      "java": 21,
+      "url": "https://files.bxteam.org/divinemc/versions/1.21.4/476/divinemc-1.21.4-476.jar",
+      "hash": "sha256-s2Ohs73LKTwH09D7XoLx2QAgXZSQw0DajHeiuHcKCEE="
+    },
+    "1.21.3": {
+      "build": 418,
+      "channel": "stable",
+      "java": 21,
+      "url": "https://files.bxteam.org/divinemc/versions/1.21.3/418/DivineMC-paperclip-1.21.3-R0.1-SNAPSHOT-reobf.jar",
+      "hash": "sha256-5VaRqL0kixoA2XJ9t0v2z7IwF+Y3QTskPyqZz75h9Sg="
+    },
+    "1.21.1": {
+      "build": 413,
+      "channel": "stable",
+      "java": 21,
+      "url": "https://files.bxteam.org/divinemc/versions/1.21.1/413/DivineMC-paperclip-1.21.1-R0.1-SNAPSHOT-reobf.jar",
+      "hash": "sha256-sNq8IenGpD+3/aYfKelFyCKEbT6XH1d9I5ULPDz6BQc="
+    },
+    "1.21": {
+      "build": 400,
+      "channel": "stable",
+      "java": 21,
+      "url": "https://files.bxteam.org/divinemc/versions/1.21/400/DivineMC-paperclip-1.21-R0.1-SNAPSHOT-reobf.jar",
+      "hash": "sha256-5O/kWfKZpbuAzsvRHHXZZUcV7jlE8yNZmTZEBe13xXA="
+    },
+    "1.20.6": {
+      "build": 364,
+      "channel": "stable",
+      "java": 21,
+      "url": "https://files.bxteam.org/divinemc/versions/1.20.6/364/DivineMC-paperclip-1.20.6-R0.1-SNAPSHOT-reobf.jar",
+      "hash": "sha256-vAuBhkotfFjzHb+28nQKpj4OG3EMWkRU0Dbg4c1dvdg="
+    },
+    "1.20.4": {
+      "build": 325,
+      "channel": "stable",
+      "java": 17,
+      "url": "https://files.bxteam.org/divinemc/versions/1.20.4/325/DivineMC-paperclip-1.20.4-R0.1-SNAPSHOT-reobf.jar",
+      "hash": "sha256-uCVKv+Yu9qQt35EcJFMGDcqebs86FmzHp0GUY7scqhM="
+    },
+    "1.20.2": {
+      "build": 244,
+      "channel": "stable",
+      "java": 17,
+      "url": "https://files.bxteam.org/divinemc/versions/1.20.2/244/DivineMC-paperclip-1.20.2-R0.1-SNAPSHOT-reobf.jar",
+      "hash": "sha256-PREmQ7MplCgozpOKQ1egHnWRUsqWGG13UZEccnYwUlc="
+    },
+    "1.20.1": {
+      "build": 214,
+      "channel": "stable",
+      "java": 17,
+      "url": "https://files.bxteam.org/divinemc/versions/1.20.1/214/DivineMC-paperclip-1.20.1-R0.1-SNAPSHOT-reobf.jar",
+      "hash": "sha256-oPdDilgkTeydpkJCl8j4SRnrMu78GTFmd/f80pPEzns="
+    },
+    "1.20": {
+      "build": 160,
+      "channel": "stable",
+      "java": 17,
+      "url": "https://files.bxteam.org/divinemc/versions/1.20/160/DivineMC-paperclip-1.20-R0.1-SNAPSHOT-reobf.jar",
+      "hash": "sha256-U/d1o0yx59+6DRxd8nXmL0kRkwM8/erjzerf8wx0zxM="
+    }
+  }
+}
diff --git a/pkgs/by-name/di/divinemc/versions.nix b/pkgs/by-name/di/divinemc/versions.nix
new file mode 100644
index 000000000000..88c02fb9ee1c
--- /dev/null
+++ b/pkgs/by-name/di/divinemc/versions.nix
@@ -0,0 +1,16 @@
+{
+  lib,
+  callPackage,
+}:
+
+let
+  data = lib.importJSON ./versions.json;
+
+  escapeVersion = builtins.replaceStrings [ "." ] [ "_" ];
+in
+lib.recurseIntoAttrs (
+  lib.mapAttrs' (version: meta: {
+    name = "divinemc-${escapeVersion version}";
+    value = callPackage ./generic.nix ({ inherit version; } // meta);
+  }) data.versions
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2946c515f9b7..9c54440c76ba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9912,6 +9912,8 @@ with pkgs;
 
   ddnet-server = ddnet.override { buildClient = false; };
 
+  divinemcServers = callPackage ../by-name/di/divinemc/versions.nix { };
+
   dwarf-fortress-packages = recurseIntoAttrs (callPackage ../games/dwarf-fortress { });
 
   inherit (dwarf-fortress-packages) dwarf-fortress dwarf-fortress-full dwarf-therapist;
