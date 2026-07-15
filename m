From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt5.qtmacextras: fix build
Date: Wed, 15 Jul 2026 02:13:57 +0000
Message-ID: <542036.patch.064a1797835e@nixpkgs.nixlore.dev>
In-Reply-To: <542036@nixpkgs.nixlore.dev>
References: <542036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542036/commits/064a1797835e5291cb68a3f2341a4cb5a88e88cf
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/modules/qtmacextras.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/modules/qtmacextras.nix b/pkgs/development/libraries/qt-5/modules/qtmacextras.nix
index 38fc7d0caae1..d54096a0ea31 100644
--- a/pkgs/development/libraries/qt-5/modules/qtmacextras.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtmacextras.nix
@@ -2,11 +2,17 @@
   lib,
   qtModule,
   qtbase,
+  llvmPackages,
 }:
 
 qtModule {
   pname = "qtmacextras";
   propagatedBuildInputs = [ qtbase ];
+
+  # TODO: Remove once #536365 reaches this branch
+  nativeBuildInputs = [ llvmPackages.lld ];
+  env.NIX_CFLAGS_LINK = "-fuse-ld=lld";
+
   meta = {
     maintainers = [ ];
     platforms = lib.platforms.darwin;
