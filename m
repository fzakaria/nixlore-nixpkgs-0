From: "DeftDawg" <deftdawg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jules: init at 0.1.42
Date: Mon, 05 Jan 2026 20:16:25 +0000
Message-ID: <477266.patch.833844aab2b4@nixpkgs.nixlore.dev>
In-Reply-To: <477266@nixpkgs.nixlore.dev>
References: <477266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477266/commits/833844aab2b407da42865c867091c25ab05cb9a0
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/jules/package-lock.json | 89 +++++++++++++++++++++++
 pkgs/by-name/ju/jules/package.nix       | 96 +++++++++++++++++++++++++
 pkgs/by-name/ju/jules/update.sh         | 34 +++++++++
 3 files changed, 219 insertions(+)
 create mode 100644 pkgs/by-name/ju/jules/package-lock.json
 create mode 100644 pkgs/by-name/ju/jules/package.nix
 create mode 100755 pkgs/by-name/ju/jules/update.sh

diff --git a/pkgs/by-name/ju/jules/package-lock.json b/pkgs/by-name/ju/jules/package-lock.json
new file mode 100644
index 000000000000..1a688112530b
--- /dev/null
+++ b/pkgs/by-name/ju/jules/package-lock.json
@@ -0,0 +1,89 @@
+{
+  "name": "@google/jules",
+  "version": "0.1.42",
+  "lockfileVersion": 3,
+  "requires": true,
+  "packages": {
+    "": {
+      "name": "@google/jules",
+      "version": "0.1.42",
+      "hasInstallScript": true,
+      "dependencies": {
+        "tar": "^7.4.3"
+      },
+      "bin": {
+        "jules": "run.cjs"
+      },
+      "engines": {
+        "node": ">=18.0.0"
+      }
+    },
+    "node_modules/@isaacs/fs-minipass": {
+      "version": "4.0.1",
+      "resolved": "https://registry.npmjs.org/@isaacs/fs-minipass/-/fs-minipass-4.0.1.tgz",
+      "integrity": "sha512-wgm9Ehl2jpeqP3zw/7mo3kRHFp5MEDhqAdwy1fTGkHAwnkGOVsgpvQhL8B5n1qlb01jV3n/bI0ZfZp5lWA1k4w==",
+      "license": "ISC",
+      "dependencies": {
+        "minipass": "^7.0.4"
+      },
+      "engines": {
+        "node": ">=18.0.0"
+      }
+    },
+    "node_modules/chownr": {
+      "version": "3.0.0",
+      "resolved": "https://registry.npmjs.org/chownr/-/chownr-3.0.0.tgz",
+      "integrity": "sha512-+IxzY9BZOQd/XuYPRmrvEVjF/nqj5kgT4kEq7VofrDoM1MxoRjEWkrCC3EtLi59TVawxTAn+orJwFQcrqEN1+g==",
+      "license": "BlueOak-1.0.0",
+      "engines": {
+        "node": ">=18"
+      }
+    },
+    "node_modules/minipass": {
+      "version": "7.1.2",
+      "resolved": "https://registry.npmjs.org/minipass/-/minipass-7.1.2.tgz",
+      "integrity": "sha512-qOOzS1cBTWYF4BH8fVePDBOO9iptMnGUEZwNc/cMWnTV2nVLZ7VoNWEPHkYczZA0pdoA7dl6e7FL659nX9S2aw==",
+      "license": "ISC",
+      "engines": {
+        "node": ">=16 || 14 >=14.17"
+      }
+    },
+    "node_modules/minizlib": {
+      "version": "3.1.0",
+      "resolved": "https://registry.npmjs.org/minizlib/-/minizlib-3.1.0.tgz",
+      "integrity": "sha512-KZxYo1BUkWD2TVFLr0MQoM8vUUigWD3LlD83a/75BqC+4qE0Hb1Vo5v1FgcfaNXvfXzr+5EhQ6ing/CaBijTlw==",
+      "license": "MIT",
+      "dependencies": {
+        "minipass": "^7.1.2"
+      },
+      "engines": {
+        "node": ">= 18"
+      }
+    },
+    "node_modules/tar": {
+      "version": "7.5.2",
+      "resolved": "https://registry.npmjs.org/tar/-/tar-7.5.2.tgz",
+      "integrity": "sha512-7NyxrTE4Anh8km8iEy7o0QYPs+0JKBTj5ZaqHg6B39erLg0qYXN3BijtShwbsNSvQ+LN75+KV+C4QR/f6Gwnpg==",
+      "license": "BlueOak-1.0.0",
+      "dependencies": {
+        "@isaacs/fs-minipass": "^4.0.0",
+        "chownr": "^3.0.0",
+        "minipass": "^7.1.2",
+        "minizlib": "^3.1.0",
+        "yallist": "^5.0.0"
+      },
+      "engines": {
+        "node": ">=18"
+      }
+    },
+    "node_modules/yallist": {
+      "version": "5.0.0",
+      "resolved": "https://registry.npmjs.org/yallist/-/yallist-5.0.0.tgz",
+      "integrity": "sha512-YgvUTfwqyc7UXVMrB+SImsVYSmTS8X/tSrtdNZMImM+n7+QTriRXyXim0mBrTXNeqzVF0KWGgHPeiyViFFrNDw==",
+      "license": "BlueOak-1.0.0",
+      "engines": {
+        "node": ">=18"
+      }
+    }
+  }
+}
diff --git a/pkgs/by-name/ju/jules/package.nix b/pkgs/by-name/ju/jules/package.nix
new file mode 100644
index 000000000000..3701215aa462
--- /dev/null
+++ b/pkgs/by-name/ju/jules/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchzip,
+  fetchurl,
+  autoPatchelfHook,
+  stdenv,
+}:
+
+let
+  version = "0.1.42";
+
+  # Platform-specific binary sources
+  binarySources = {
+    x86_64-linux = {
+      platform = "linux";
+      arch = "amd64";
+      hash = "sha256-c869LI+Jubsk703MuM15Q8y2npmzfeJnwvV5Mjen0QM=";
+    };
+    aarch64-linux = {
+      platform = "linux";
+      arch = "arm64";
+      hash = "sha256-cB0Eo25xUC3G6p/Jc0U7IsoIVQatLLqmwLZzkX7N+/w=";
+    };
+    x86_64-darwin = {
+      platform = "darwin";
+      arch = "amd64";
+      hash = "sha256-CYqHk6+o1pMJmM9rQvr4+/RKjTZS7jBcAzWltybhFnQ=";
+    };
+    aarch64-darwin = {
+      platform = "darwin";
+      arch = "arm64";
+      hash = "sha256-iedh0tQC3dLObgY0Xf5HPfwCSxqYp2OZCQ9xPuKuklQ=";
+    };
+  };
+
+  binarySource =
+    binarySources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  julesBinary = fetchurl {
+    url = "https://storage.googleapis.com/jules-cli/v${version}/jules_external_v${version}_${binarySource.platform}_${binarySource.arch}.tar.gz";
+    inherit (binarySource) hash;
+  };
+in
+buildNpmPackage (finalAttrs: {
+  pname = "jules";
+  inherit version;
+
+  src = fetchzip {
+    url = "https://registry.npmjs.org/@google/jules/-/jules-${version}.tgz";
+    hash = "sha256-EPOcnUChxdWtDvXqHPd2k9hkeNOA0SB9SH7yP+mMLoQ=";
+  };
+
+  postPatch = ''
+    cp ${./package-lock.json} package-lock.json
+  '';
+
+  npmDepsHash = "sha256-CIYydNcEavCbyupQAUGkT3AWv/2ih/IIrQccGmEHW+k=";
+
+  dontNpmBuild = true;
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.cc.lib ];
+
+  postInstall = ''
+    # Extract and install the pre-built binary
+    tar -xzf ${julesBinary} -C $out/lib/node_modules/@google/jules
+    chmod +x $out/lib/node_modules/@google/jules/jules
+
+    # Link the binary directly instead of using the node wrapper
+    rm $out/bin/jules
+    ln -s $out/lib/node_modules/@google/jules/jules $out/bin/jules
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Jules, the asynchronous coding agent from Google, in the terminal";
+    homepage = "https://jules.google";
+    downloadPage = "https://www.npmjs.com/package/@google/jules";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      deftdawg
+    ];
+    mainProgram = "jules";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/ju/jules/update.sh b/pkgs/by-name/ju/jules/update.sh
new file mode 100755
index 000000000000..cfa0e0424af1
--- /dev/null
+++ b/pkgs/by-name/ju/jules/update.sh
@@ -0,0 +1,34 @@
+#!/usr/bin/env nix
+#!nix shell --ignore-environment .#cacert .#nodejs .#git .#nix-update .#nix .#gnused .#findutils .#bash .#curl .#jq --command bash
+
+set -euo pipefail
+
+version=$(npm view @google/jules version)
+
+# Update version and hashes for the npm package
+NIXPKGS_ALLOW_UNFREE=1 nix-update jules --version="$version" --generate-lockfile
+
+# Update the binary hashes for all platforms
+declare -A platforms=(
+  ["x86_64-linux"]="linux_amd64"
+  ["aarch64-linux"]="linux_arm64"
+  ["x86_64-darwin"]="darwin_amd64"
+  ["aarch64-darwin"]="darwin_arm64"
+)
+
+for nix_platform in "${!platforms[@]}"; do
+  binary_suffix="${platforms[$nix_platform]}"
+  binary_url="https://storage.googleapis.com/jules-cli/v${version}/jules_external_v${version}_${binary_suffix}.tar.gz"
+  binary_hash=$(nix-prefetch-url "$binary_url" 2>/dev/null | xargs nix hash convert --hash-algo sha256 --to sri)
+  # Update the hash for this platform
+  sed -i "/${nix_platform}/,/hash = /s|hash = \"sha256-[^\"]*\"|hash = \"${binary_hash}\"|" pkgs/by-name/ju/jules/package.nix
+done
+
+# Update the version in the binary URL pattern
+sed -i "s|jules_external_v[0-9.]*_|jules_external_v${version}_|g" pkgs/by-name/ju/jules/package.nix
+
+# nix-update can't update package-lock.json along with npmDepsHash
+# TODO: Remove this workaround if nix-update can update package-lock.json along with npmDepsHash.
+(nix-build --expr '((import ./.) { system = builtins.currentSystem; }).jules.npmDeps.overrideAttrs { outputHash = ""; outputHashAlgo = "sha256"; }' 2>&1 || true) \
+| sed -nE '$s/ *got: *(sha256-[A-Za-z0-9+/=-]+).*/\1/p' \
+| xargs -I{} sed -i 's|npmDepsHash = "sha256-[^"]*";|npmDepsHash = "{}";|' pkgs/by-name/ju/jules/package.nix
