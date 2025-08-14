From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix: enable separateDebugInfo (on non-static linux builds)
Date: Thu, 14 Aug 2025 09:05:42 +0000
Message-ID: <433603.patch.2abdb7f7e701@nixpkgs.nixlore.dev>
In-Reply-To: <433603@nixpkgs.nixlore.dev>
References: <433603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433603/commits/2abdb7f7e701d2f182db1eff80e2fa9942f237e8
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `separateDebugInfo` condition in common-meson.nix was switched;
common-autoconf.nix and components.nix are both conditioned on `!static`
---
 pkgs/tools/package-management/nix/common-meson.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/common-meson.nix b/pkgs/tools/package-management/nix/common-meson.nix
index f41f9e986a29..1c67379a8a59 100644
--- a/pkgs/tools/package-management/nix/common-meson.nix
+++ b/pkgs/tools/package-management/nix/common-meson.nix
@@ -230,7 +230,7 @@ stdenv.mkDerivation (finalAttrs: {
       export MANPATH=$man/share/man:$MANPATH
     '';
 
-  separateDebugInfo = stdenv.hostPlatform.isLinux && enableStatic;
+  separateDebugInfo = stdenv.hostPlatform.isLinux && !enableStatic;
 
   passthru = {
     inherit aws-sdk-cpp boehmgc;
