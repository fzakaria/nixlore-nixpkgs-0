From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] dtrx: remove a usage of `with`
Date: Mon, 08 Jun 2026 01:58:19 +0000
Message-ID: <529351.patch.eca56b5a7d85@nixpkgs.nixlore.dev>
In-Reply-To: <529351@nixpkgs.nixlore.dev>
References: <529351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529351/commits/eca56b5a7d857175f6615310fd06e11065f13a06
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dtrx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dt/dtrx/package.nix b/pkgs/by-name/dt/dtrx/package.nix
index afa0e11fa035..71d9e13a080f 100644
--- a/pkgs/by-name/dt/dtrx/package.nix
+++ b/pkgs/by-name/dt/dtrx/package.nix
@@ -64,8 +64,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ''--prefix PATH : "${lib.makeBinPath archivers}"''
   ];
 
-  build-system = with python3Packages; [
-    setuptools
+  build-system = [
+    python3Packages.setuptools
   ];
 
   nativeCheckInputs = archivers ++ [
