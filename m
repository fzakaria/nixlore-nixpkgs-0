From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] rkdeveloptool: unstable-2025-03-07 -> 0-unstable-2025-03-07
Date: Tue, 18 Nov 2025 20:29:00 +0000
Message-ID: <462998.patch.35fe10e05b0d@nixpkgs.nixlore.dev>
In-Reply-To: <462998@nixpkgs.nixlore.dev>
References: <462998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462998/commits/35fe10e05b0ddab062ce404bcd44794813628f8a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rockchip-linux/rkdeveloptool/compare/304f073752fd25c854e1bcf05d8e7f925b1f4e14...304f073752fd25c854e1bcf05d8e7f925b1f4e14
---
 pkgs/by-name/rk/rkdeveloptool/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rk/rkdeveloptool/package.nix b/pkgs/by-name/rk/rkdeveloptool/package.nix
index 25f77a07ba3f..94a6aa1b6d98 100644
--- a/pkgs/by-name/rk/rkdeveloptool/package.nix
+++ b/pkgs/by-name/rk/rkdeveloptool/package.nix
@@ -5,11 +5,12 @@
   autoreconfHook,
   pkg-config,
   libusb1,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation {
   pname = "rkdeveloptool";
-  version = "unstable-2025-03-07";
+  version = "0-unstable-2025-03-07";
 
   src = fetchFromGitHub {
     owner = "rockchip-linux";
@@ -31,6 +32,10 @@ stdenv.mkDerivation {
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ "-Wno-error=vla-cxx-extension" ]
   );
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     homepage = "https://github.com/rockchip-linux/rkdeveloptool";
     description = "Tool from Rockchip to communicate with Rockusb devices";
