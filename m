From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libstartup_notification: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 06:35:43 +0000
Message-ID: <595410.patch.dbbfe0cf8a8d@nixpkgs.nixlore.dev>
In-Reply-To: <595410@nixpkgs.nixlore.dev>
References: <595410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595410/commits/dbbfe0cf8a8d96cb4b623a8bbeb02a42a21aad6e
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/libstartup_notification/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libstartup_notification/package.nix b/pkgs/by-name/li/libstartup_notification/package.nix
index 2e8d138d36b9..6a92d920a415 100644
--- a/pkgs/by-name/li/libstartup_notification/package.nix
+++ b/pkgs/by-name/li/libstartup_notification/package.nix
@@ -6,6 +6,7 @@
   libxcb,
   pkg-config,
   libxcb-util,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -13,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.12";
   src = fetchurl {
     url = "https://www.freedesktop.org/software/startup-notification/releases/startup-notification-${finalAttrs.version}.tar.gz";
-    sha256 = "3c391f7e930c583095045cd2d10eb73a64f085c7fde9d260f2652c7cb3cfbe4a";
+    hash = "sha256-PDkffpMMWDCVBFzS0Q63OmTwhcf96dJg8mUsfLPPvko=";
   };
 
   configureFlags = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
@@ -27,9 +28,15 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb-util
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     homepage = "https://www.freedesktop.org/software/startup-notification";
     description = "Application startup notification and feedback library";
     license = lib.licenses.lgpl2;
+    pkgConfigModules = [ "libstartup-notification-1.0" ];
   };
 })
