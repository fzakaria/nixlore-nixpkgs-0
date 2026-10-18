From: "zirancumin" <zirancumin@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cdecl: 18.5 -> 18.7.2
Date: Sun, 18 Oct 2026 05:51:41 +0000
Message-ID: <575496.patch.5dbddf6a3765@nixpkgs.nixlore.dev>
In-Reply-To: <575496@nixpkgs.nixlore.dev>
References: <575496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575496/commits/5dbddf6a37652d8078026da0dca82d56e0152714
X-GitHub-Login: zirancumin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdecl/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cd/cdecl/package.nix b/pkgs/by-name/cd/cdecl/package.nix
index 494604a65625..93d93d6d5535 100644
--- a/pkgs/by-name/cd/cdecl/package.nix
+++ b/pkgs/by-name/cd/cdecl/package.nix
@@ -11,18 +11,23 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cdecl";
-  version = "18.5";
+  version = "18.7.2";
 
   src = fetchFromGitHub {
     owner = "paul-j-lucas";
     repo = "cdecl";
     tag = "cdecl-${finalAttrs.version}";
-    hash = "sha256-cC098+W8cbcumBv+3ZFwGYXmens4u0aQSx5Lvw6maYM=";
+    hash = "sha256-j6NEKnc/2j4Btlo1fzTWoO0DdqRNV9iksRQCADaW3w8=";
   };
 
   strictDeps = true;
   preConfigure = "./bootstrap";
 
+  # Manually generate lexer.c to avoid triggering the broken ylwrap logic
+  preBuild = ''
+    flex -o src/lexer.c src/lexer.l
+  '';
+
   nativeBuildInputs = [
     autoconf
     automake
@@ -70,9 +75,11 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/paul-j-lucas/cdecl";
     changelog = "https://github.com/paul-j-lucas/cdecl/blob/cdecl-${finalAttrs.version}/ChangeLog";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ sigmanificient ];
+    maintainers = with lib.maintainers; [
+      sigmanificient
+      zirancumin
+    ];
     platforms = lib.platforms.unix;
     mainProgram = "cdecl";
-    broken = true;
   };
 })
