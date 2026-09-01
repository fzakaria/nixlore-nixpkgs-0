From: "Your Name" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Add Lumen browser package and Nix configuration
Date: Tue, 01 Sep 2026 13:04:06 +0000
Message-ID: <558790.patch.fef8dbde21fe@nixpkgs.nixlore.dev>
In-Reply-To: <558790@nixpkgs.nixlore.dev>
References: <558790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558790/commits/fef8dbde21fe9bfd66b0addc3cd38f010b5c7692
X-GitHub-Login: 8E1P2E8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 package-lock.json                             |  6 ++++
 .../lu/lumen-browser/package-lock.json        |  6 ++++
 pkgs/by-name/lu/lumen-browser/package.nix     | 33 ++++++++++++-------
 shell.nix                                     |  4 +++
 4 files changed, 38 insertions(+), 11 deletions(-)
 create mode 100644 package-lock.json
 create mode 100644 pkgs/by-name/lu/lumen-browser/package-lock.json
 create mode 100644 shell.nix

diff --git a/package-lock.json b/package-lock.json
new file mode 100644
index 000000000000..016902487a60
--- /dev/null
+++ b/package-lock.json
@@ -0,0 +1,6 @@
+{
+  "name": "lumen-browser",
+  "lockfileVersion": 3,
+  "requires": true,
+  "packages": {}
+}
diff --git a/pkgs/by-name/lu/lumen-browser/package-lock.json b/pkgs/by-name/lu/lumen-browser/package-lock.json
new file mode 100644
index 000000000000..016902487a60
--- /dev/null
+++ b/pkgs/by-name/lu/lumen-browser/package-lock.json
@@ -0,0 +1,6 @@
+{
+  "name": "lumen-browser",
+  "lockfileVersion": 3,
+  "requires": true,
+  "packages": {}
+}
diff --git a/pkgs/by-name/lu/lumen-browser/package.nix b/pkgs/by-name/lu/lumen-browser/package.nix
index 88e44cbfd95c..afd92bf37bd5 100644
--- a/pkgs/by-name/lu/lumen-browser/package.nix
+++ b/pkgs/by-name/lu/lumen-browser/package.nix
@@ -1,32 +1,43 @@
 { lib
-, stdenv
+, buildNpmPackage
 , fetchFromGitHub
-,
+, makeWrapper
+, electron
 }:
 
-stdenv.mkDerivation {
+buildNpmPackage rec {
   pname = "lumen-browser";
   version = "0.9.9";
 
   src = fetchFromGitHub {
     owner = "network-lumen";
     repo = "browser";
-    rev = "v0.9.9";
-    sha256 = "sha256-soVW0Wj5Jf/GUoUc5xzGC2OROacChRMj0FR9dzqqjwk=";
+    rev = "v${version}";
+    hash = "sha256-soVW0Wj5Jf/GUoUc5xzGC2OROacChRMj0FR9dzqqjwk=";
   };
 
-  installPhase = ''
+  npmDepsHash = "sha256-OtwQkkGzbqC9Z4qgg5A9xfFUoOsbjr7t2wGsZnNsCNY=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  npmFlags = [ "--ignore-scripts" ];
+
+  dontNpmBuild = false;
+
+  postInstall = ''
+    cp -r . $out/lib/node_modules/lumen-browser/
+
     mkdir -p $out/bin
-    echo "Installing lumen-browser from source..."
-    # Add actual build/install steps here once source structure is verified
-    touch $out/bin/lumen-browser
-    chmod +x $out/bin/lumen-browser
+    makeWrapper ${electron}/bin/electron $out/bin/lumen-browser \
+      --add-flags "$out/lib/node_modules/lumen-browser/electron/main.cjs" \
+      --add-flags "\$@"
   '';
 
   meta = with lib; {
     description = "Native browser for the Lumen ecosystem providing direct access to on-chain state and IPFS";
     homepage = "https://github.com/network-lumen/browser";
-    license = licenses.unfree;
+    license = licenses.mit;
     platforms = [ "x86_64-linux" ];
+    mainProgram = "lumen-browser";
   };
 }
diff --git a/shell.nix b/shell.nix
new file mode 100644
index 000000000000..63b0c8bed4b3
--- /dev/null
+++ b/shell.nix
@@ -0,0 +1,4 @@
+let pkgs = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz") {};
+in pkgs.mkShell {
+  buildInputs = [ pkgs.nodejs pkgs.kubo pkgs.electron ];
+}
