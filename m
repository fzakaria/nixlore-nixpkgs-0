From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libiconvReal: disable the setup hook on Darwin
Date: Sat, 18 Apr 2026 03:32:19 +0000
Message-ID: <511070.patch.116c4b577428@nixpkgs.nixlore.dev>
In-Reply-To: <511070@nixpkgs.nixlore.dev>
References: <511070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511070/commits/116c4b57742865ab13a4d07d40196b21815523f3
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This mirrors the Darwin libiconv package, which does not provide a setup
hook. It is expected that libiconv will be linked explicitly on Darwin.
---
 pkgs/development/libraries/libiconv/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libiconv/default.nix b/pkgs/development/libraries/libiconv/default.nix
index 966b3840f0c9..d4b4711a4ac6 100644
--- a/pkgs/development/libraries/libiconv/default.nix
+++ b/pkgs/development/libraries/libiconv/default.nix
@@ -28,9 +28,13 @@ stdenv.mkDerivation rec {
   # https://github.com/NixOS/nixpkgs/pull/192630#discussion_r978985593
   hardeningDisable = lib.optional (stdenv.hostPlatform.libc == "bionic") "fortify";
 
-  setupHooks = [
-    ../../../build-support/setup-hooks/role.bash
-    ./setup-hook.sh
+  setupHooks =
+    # Match the default behavior on Darwin, which does not automatically link libiconv.
+    lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      ../../../build-support/setup-hooks/role.bash
+      ./setup-hook.sh
+    ];
+
   patches = [
     # Add support for the UTF-8-MAC encoding. This is needed for correct behavior of applications that interact with
     # the filesystem on Darwin because it uses a variant of NFD to store filenames.
