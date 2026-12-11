From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] apcupsd: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:23:43 +0000
Message-ID: <600699.patch.246f10bc3657@nixpkgs.nixlore.dev>
In-Reply-To: <600699@nixpkgs.nixlore.dev>
References: <600699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600699/commits/246f10bc3657a1db68a6a21f4df9944e4980e3d9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apcupsd/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ap/apcupsd/package.nix b/pkgs/by-name/ap/apcupsd/package.nix
index e947a598a54b..17c075ec9c30 100644
--- a/pkgs/by-name/ap/apcupsd/package.nix
+++ b/pkgs/by-name/ap/apcupsd/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   pkg-config,
   systemd,
   unixtools,
@@ -26,17 +27,22 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0rwqiyzlg9p0szf3x6q1ppvrw6f6dbpn2rc5z623fk3bkdalhxyv";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     man
     unixtools.col
   ];
 
-  buildInputs =
-    lib.optional enableCgiScripts gd
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      libusb-compat-0_1
-    ];
+  buildInputs = [
+    bashNonInteractive # Shebangs of the event scripts in etc/apcupsd
+  ]
+  ++ lib.optional enableCgiScripts gd
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    libusb-compat-0_1
+  ];
 
   prePatch = ''
     sed -e "s,\$(INSTALL_PROGRAM) \$(STRIP),\$(INSTALL_PROGRAM)," \
