From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pulseaudio: add pkgConfigModules, cmakeConfigModules, testers
Date: Thu, 26 Nov 2026 11:41:31 +0000
Message-ID: <593585.patch.c390b45979a6@nixpkgs.nixlore.dev>
In-Reply-To: <593585@nixpkgs.nixlore.dev>
References: <593585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593585/commits/c390b45979a61b18af0120da75da44b499f58c2e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulseaudio/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/pu/pulseaudio/package.nix b/pkgs/by-name/pu/pulseaudio/package.nix
index 54e430bf5900..4832b6bbd8de 100644
--- a/pkgs/by-name/pu/pulseaudio/package.nix
+++ b/pkgs/by-name/pu/pulseaudio/package.nix
@@ -41,6 +41,7 @@
   wrapGAppsHook3,
   fetchpatch2,
   nixosTests,
+  testers,
 
   x11Support ? false,
 
@@ -285,6 +286,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests = {
     inherit (nixosTests) pulseaudio pulseaudio-tcp;
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+    };
   };
 
   __structuredAttrs = true;
@@ -298,6 +305,14 @@ stdenv.mkDerivation (finalAttrs: {
 
     # https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/issues/1089
     badPlatforms = [ lib.systems.inspect.platformPatterns.isStatic ];
+    pkgConfigModules = [
+      "libpulse"
+      "libpulse-simple"
+      "libpulse-mainloop-glib"
+    ];
+    cmakeConfigModules = [
+      "PulseAudio"
+    ];
 
     longDescription = ''
       PulseAudio is a sound server for POSIX and Win32 systems.  A
