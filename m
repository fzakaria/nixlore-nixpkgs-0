From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] editline: add pkgConfigModules/hasPkgConfigModules
Date: Tue, 24 Nov 2026 11:17:57 +0000
Message-ID: <592524.patch.e68c4583ef0f@nixpkgs.nixlore.dev>
In-Reply-To: <592524@nixpkgs.nixlore.dev>
References: <592524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592524/commits/e68c4583ef0f45ab4509bbc9a70f18c933e1577d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/editline/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ed/editline/package.nix b/pkgs/by-name/ed/editline/package.nix
index baec1efa3824..907f04cdba4e 100644
--- a/pkgs/by-name/ed/editline/package.nix
+++ b/pkgs/by-name/ed/editline/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   autoreconfHook,
   nix-update-script,
+  testers,
   ncurses ? null,
 
   # Enable `termcap` (`ncurses`) support.
@@ -50,7 +51,13 @@ stdenv.mkDerivation (finalAttrs: {
     "doc"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      version = "1.17.2-pre";
+    };
+  };
 
   meta = {
     homepage = "https://troglobit.com/projects/editline/";
@@ -58,5 +65,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsdOriginal;
     maintainers = with lib.maintainers; [ oxalica ];
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "libeditline" ];
   };
 })
