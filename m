From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acme-client: 1.3.3 -> 1.3.7, fix src url, adopt, updateScript
Date: Thu, 23 Apr 2026 22:29:00 +0000
Message-ID: <512932.patch.7e227a165d55@nixpkgs.nixlore.dev>
In-Reply-To: <512932@nixpkgs.nixlore.dev>
References: <512932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512932/commits/7e227a165d55723a2cc43026cb5ddfb58d3a4654
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://git.wolfsden.cz/acme-client-portable/diff/?id=v1.3.7&id2=v1.3.5
Changelog: https://git.wolfsden.cz/acme-client-portable/tree/NEWS?id=v1.3.7
---
 pkgs/by-name/ac/acme-client/package.nix | 13 +++++++++----
 pkgs/by-name/ac/acme-client/update.sh   | 10 ++++++++++
 2 files changed, 19 insertions(+), 4 deletions(-)
 create mode 100755 pkgs/by-name/ac/acme-client/update.sh

diff --git a/pkgs/by-name/ac/acme-client/package.nix b/pkgs/by-name/ac/acme-client/package.nix
index d08602b7d3f3..01903febec36 100644
--- a/pkgs/by-name/ac/acme-client/package.nix
+++ b/pkgs/by-name/ac/acme-client/package.nix
@@ -9,11 +9,11 @@
 
 gccStdenv.mkDerivation (finalAttrs: {
   pname = "acme-client";
-  version = "1.3.3";
+  version = "1.3.7";
 
   src = fetchurl {
-    url = "https://data.wolfsden.cz/sources/acme-client-${finalAttrs.version}.tar.gz";
-    hash = "sha256-HJOk2vlDD7ADrLdf/eLEp+teu9XN0KrghEe6y4FIDoI=";
+    url = "https://files.wolfsden.cz/releases/acme-client/acme-client-${finalAttrs.version}.tar.gz";
+    hash = "sha256-Mq+6epLcgEnlQ0JAPYCxGQu7EM0VS0Y32PYuvEuliAE=";
   };
 
   nativeBuildInputs = [
@@ -29,12 +29,17 @@ gccStdenv.mkDerivation (finalAttrs: {
     "PREFIX=${placeholder "out"}"
   ];
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Secure ACME/Let's Encrypt client";
     homepage = "https://git.wolfsden.cz/acme-client-portable";
     platforms = lib.platforms.unix;
     license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [ pmahoney ];
+    maintainers = with lib.maintainers; [
+      pmahoney
+      kybe236
+    ];
     mainProgram = "acme-client";
   };
 })
diff --git a/pkgs/by-name/ac/acme-client/update.sh b/pkgs/by-name/ac/acme-client/update.sh
new file mode 100755
index 000000000000..6b6034bd26cb
--- /dev/null
+++ b/pkgs/by-name/ac/acme-client/update.sh
@@ -0,0 +1,10 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnugrep nix-update
+
+set -euo pipefail
+
+VERSION=$(curl https://files.wolfsden.cz/releases/acme-client/ | grep -oP 'acme-client-\K\d+\.\d+\.\d+(?=\.tar\.gz)' | sort -V | tail -n1)
+
+echo ">> acme-client: $VERSION"
+
+nix-update --version "$VERSION" acme-client
