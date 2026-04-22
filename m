From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlf: 1.4.1 -> 1.4.1-unstable-2026-03-27
Date: Wed, 22 Apr 2026 22:19:18 +0000
Message-ID: <512561.patch.7362e80be8bd@nixpkgs.nixlore.dev>
In-Reply-To: <512561@nixpkgs.nixlore.dev>
References: <512561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512561/commits/7362e80be8bd9addc7c70de662cddb417ecc8d6a
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlf/package.nix | 39 +++++++++++++++++++--------------
 1 file changed, 22 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/tl/tlf/package.nix b/pkgs/by-name/tl/tlf/package.nix
index 4f33277cbdf8..248f55cda2d6 100644
--- a/pkgs/by-name/tl/tlf/package.nix
+++ b/pkgs/by-name/tl/tlf/package.nix
@@ -9,53 +9,58 @@
   pkg-config,
   glib,
   perl,
+  python3Packages,
   ncurses5,
   hamlib,
   xmlrpc_c,
+  pythonPluginSupport ? true,
+  python3,
+  cmocka,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tlf";
-  version = "1.4.1";
+  version = "1.4.1-unstable-2026-03-27";
 
   src = fetchFromGitHub {
-    owner = "tlf";
+    owner = "Tlf";
     repo = "tlf";
-    rev = "tlf-${finalAttrs.version}";
-    sha256 = "1xpgs4k27pjd9mianfknknp6mf34365bcp96wrv5xh4dhph573rj";
+    rev = "e6385f88ad793043d874b89d56d29bea5dac4e26";
+    hash = "sha256-XYj0vUqxnc6SuH+fV0EWgVBV3W1W2yhMCK/zcEWrMQ4=";
   };
 
-  patches = [
-    # Pull upstream fix for ncurses-6.3:
-    #   https://github.com/Tlf/tlf/pull/282
-    # We use Debian's patch as upstream fixes don't apply as is due to
-    # related code changes. The change will be a part of 1.4.2 release.
-    (fetchpatch {
-      name = "ncurses-6.3.patch";
-      url = "https://salsa.debian.org/debian-hamradio-team/tlf/-/raw/5a2d79fc35bde97f653b1373fd970d41fe01a3ec/debian/patches/warnings-as-errors.patch?inline=false";
-      sha256 = "1zi1dd4vqkgl2pg29lnhj91ralqg58gmkzq9fkcx0dyakbjm6070";
-    })
-  ];
-
   nativeBuildInputs = [
     autoreconfHook
     autoconf
     automake
     pkg-config
     perl
+    python3Packages.pexpect
   ];
+
   buildInputs = [
     glib
     ncurses5
     hamlib
     xmlrpc_c
+  ]
+  ++ lib.optionals pythonPluginSupport [
+    python3
   ];
 
   configureFlags = [
-    "--enable-hamlib"
     "--enable-fldigi-xmlrpc"
+  ]
+  ++ lib.optionals pythonPluginSupport [
+    "--enable-python-plugin"
   ];
 
+  nativeCheckInputs = [
+    cmocka
+  ];
+
+  doCheck = true;
+
   postInstall = ''
     mkdir -p $out/lib
     ln -s ${ncurses5.out}/lib/libtinfo.so.5 $out/lib/libtinfo.so.5
