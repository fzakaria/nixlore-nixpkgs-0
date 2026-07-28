From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mg: switch to troglobit's mg version
Date: Tue, 28 Jul 2026 08:10:20 +0000
Message-ID: <546583.patch.1fdee6acadc6@nixpkgs.nixlore.dev>
In-Reply-To: <546583@nixpkgs.nixlore.dev>
References: <546583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546583/commits/1fdee6acadc62f4ef04e8e0f0168b05e12402570
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit modifies the mg package to now use the version maintained by
troglobit, as the OpenBSD-portable version from ibara has not received
any updates in the past 2 years.

Besides, this version actually contains very cool improvements, such as
syntax highlighting and UTF-8 support.
---
 pkgs/by-name/mg/mg/package.nix | 39 ++++++++++++----------------------
 1 file changed, 14 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/mg/mg/package.nix b/pkgs/by-name/mg/mg/package.nix
index 778bfe86b032..94d3e2016a63 100644
--- a/pkgs/by-name/mg/mg/package.nix
+++ b/pkgs/by-name/mg/mg/package.nix
@@ -2,45 +2,34 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  pkg-config,
-  ncurses,
-  buildPackages,
+  autoreconfHook,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mg";
-  version = "7.3-unstable-2024-06-04";
+  version = "4.0";
 
   src = fetchFromGitHub {
-    owner = "ibara";
+    owner = "troglobit";
     repo = "mg";
-    rev = "4d4abcfc793554dbd4effdba8a3cc28ce2654c33";
-    hash = "sha256-+sp8Edu5UWv73TCNVZTeH5rl2Q5XarYrlTYHuQsroVs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ja6z/aFdsdlqAoWsevCOUySIE8At4yS3wsmDbjbU0dk=";
   };
 
-  postPatch = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
-    substituteInPlace configure --replace "./conftest" "echo"
-  '';
+  nativeBuildInputs = [ autoreconfHook ];
 
   enableParallelBuilding = true;
+  strictDeps = true;
+  __structuredAttrs = true;
 
-  makeFlags = [
-    "PKG_CONFIG=${buildPackages.pkg-config}/bin/${buildPackages.pkg-config.targetPrefix}pkg-config"
-  ];
-
-  installPhase = ''
-    install -m 555 -Dt $out/bin mg
-    install -m 444 -Dt $out/share/man/man1 mg.1
-  '';
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [ ncurses ];
+  passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Micro GNU/emacs, a portable version of the mg maintained by the OpenBSD team";
-    homepage = "https://man.openbsd.org/OpenBSD-current/man1/mg.1";
+    description = "Micro (GNU) Emacs-like text editor";
+    homepage = "https://github.com/troglobit/mg";
     license = lib.licenses.publicDomain;
     mainProgram = "mg";
     platforms = lib.platforms.all;
   };
-}
+})
