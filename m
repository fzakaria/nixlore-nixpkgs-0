From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_sipsak:_4.5.12.1_=E2=86=92_0.9.8.1-unstable-2023-06?= =?utf-8?q?-02?=
Date: Wed, 11 Nov 2026 00:09:40 +0000
Message-ID: <586489.patch.c87df6ee44f5@nixpkgs.nixlore.dev>
In-Reply-To: <586489@nixpkgs.nixlore.dev>
References: <586489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586489/commits/c87df6ee44f5b74e104d83ea63f3218c4eb71926
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fork was abandoned in 2017, the upstream has been somewhat resurrected.
The previous version was based on 0.9.6.
---
 pkgs/by-name/si/sipsak/package.nix | 38 +++++++++++++++---------------
 1 file changed, 19 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/si/sipsak/package.nix b/pkgs/by-name/si/sipsak/package.nix
index f88bd5df1c1a..8f968dec1702 100644
--- a/pkgs/by-name/si/sipsak/package.nix
+++ b/pkgs/by-name/si/sipsak/package.nix
@@ -2,46 +2,46 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  pkg-config,
   autoreconfHook,
   c-ares,
-  openssl ? null,
-  nix-update-script,
+  openssl,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sipsak";
-  version = "4.5.12.1";
+  version = "0.9.8.1-unstable-2023-06-02";
+
+  src = fetchFromGitHub {
+    owner = "nils-ohlmeier";
+    repo = "sipsak";
+    rev = "ed6a911f07012c9fdf7f5a27970bb5fc0ee541fb";
+    hash = "sha256-YoiBg6hvuUbo7VnnP4JJJCkmSjxBhtlNpWq/5XzYK7E=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+  ];
 
-  nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [
     openssl
     c-ares
   ];
 
-  # -fcommon: workaround build failure on -fno-common toolchains like upstream
-  # gcc-10. Otherwise build fails as:
-  #   ld: transport.o:/build/source/sipsak.h:323: multiple definition of
-  #     `address'; auth.o:/build/source/sipsak.h:323: first defined here
-  env.NIX_CFLAGS_COMPILE = "-std=gnu89 -fcommon";
-
-  src = fetchFromGitHub {
-    owner = "sipwise";
-    repo = "sipsak";
-    tag = "mr${finalAttrs.version}";
-    hash = "sha256-j4KF87krXvY2pcepEYRRxtadV8QxHRGICK6VrmXw5BQ=";
-  };
+  env.NIX_CFLAGS_COMPILE = "-std=gnu89";
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = unstableGitUpdater { };
   };
 
   meta = {
-    homepage = "https://github.com/sipwise/sipsak";
+    homepage = "https://github.com/nils-ohlmeier/sipsak";
     description = "SIP Swiss army knife";
     license = lib.licenses.gpl2Plus;
     maintainers = [ ];
     platforms = with lib.platforms; unix;
     mainProgram = "sipsak";
   };
-
 })
