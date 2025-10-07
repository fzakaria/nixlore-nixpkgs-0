From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "libvdpau-va-gl: fix build with cmake4"
Date: Tue, 07 Oct 2025 11:55:47 +0000
Message-ID: <449482.patch.55eedde6183c@nixpkgs.nixlore.dev>
In-Reply-To: <449482@nixpkgs.nixlore.dev>
References: <449482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449482/commits/55eedde6183c48cab437a0f2036e264996b8efdc
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 1aaad1adbe24fafeeb30b50070ff9e239314ba2b.
---
 pkgs/by-name/li/libvdpau-va-gl/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/li/libvdpau-va-gl/package.nix b/pkgs/by-name/li/libvdpau-va-gl/package.nix
index 80e97c1d9ae3..7741308d9dc1 100644
--- a/pkgs/by-name/li/libvdpau-va-gl/package.nix
+++ b/pkgs/by-name/li/libvdpau-va-gl/package.nix
@@ -42,8 +42,6 @@ stdenv.mkDerivation rec {
     libGLU
   ];
 
-  cmakeFlags = [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.5" ];
-
   doCheck = false; # fails. needs DRI access
 
   meta = with lib; {
