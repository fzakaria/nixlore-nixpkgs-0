From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] psitransfer: add updateScript
Date: Sun, 10 Aug 2025 11:52:09 +0000
Message-ID: <432504.patch.1e0c78320687@nixpkgs.nixlore.dev>
In-Reply-To: <432504@nixpkgs.nixlore.dev>
References: <432504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432504/commits/1e0c78320687bfb79f5b93e72082098d308dcd94
X-GitHub-Login: Sean-on-Git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 640d1f3005fcb34e762a5f675685efd8c87b9157)
---
 pkgs/by-name/ps/psitransfer/package.nix | 2 ++
 pkgs/by-name/ps/psitransfer/update.sh   | 8 ++++++++
 2 files changed, 10 insertions(+)
 create mode 100755 pkgs/by-name/ps/psitransfer/update.sh

diff --git a/pkgs/by-name/ps/psitransfer/package.nix b/pkgs/by-name/ps/psitransfer/package.nix
index 3d2acae9149c..529d71891438 100644
--- a/pkgs/by-name/ps/psitransfer/package.nix
+++ b/pkgs/by-name/ps/psitransfer/package.nix
@@ -48,6 +48,8 @@ buildNpmPackage (finalAttrs: {
 
   dontBuild = true;
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Simple open source self-hosted file sharing solution";
     homepage = "https://github.com/psi-4ward/psitransfer";
diff --git a/pkgs/by-name/ps/psitransfer/update.sh b/pkgs/by-name/ps/psitransfer/update.sh
new file mode 100755
index 000000000000..c4d410c717bf
--- /dev/null
+++ b/pkgs/by-name/ps/psitransfer/update.sh
@@ -0,0 +1,8 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update
+
+set -euo pipefail
+
+nix-update psitransfer --src-only --version-regex='^v(\d+\.\d+\.\d+)$'
+nix-update psitransfer.app --version=skip
+nix-update psitransfer --version=skip
