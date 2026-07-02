From: "Lee Bousfield" <ljbousfield@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] hyprlock: Enable separateDebugInfo
Date: Thu, 02 Jul 2026 20:24:52 +0000
Message-ID: <537928.patch.30c63bf7c6be@nixpkgs.nixlore.dev>
In-Reply-To: <537928@nixpkgs.nixlore.dev>
References: <537928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537928/commits/30c63bf7c6be6935e8eb0b792d19a9cd8258a9f5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c74c7bf9e49db3d9ef948fce50a3a4c37c2ed4f4)
---
 pkgs/by-name/hy/hyprlock/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/hy/hyprlock/package.nix b/pkgs/by-name/hy/hyprlock/package.nix
index a61f6f439476..f8d8ec9e07cc 100644
--- a/pkgs/by-name/hy/hyprlock/package.nix
+++ b/pkgs/by-name/hy/hyprlock/package.nix
@@ -72,6 +72,9 @@ gcc15Stdenv.mkDerivation (finalAttrs: {
     ln -s $out/share/hypr/hyprlock.conf $out/etc/xdg/hypr/hyprlock.conf
   '';
 
+  cmakeBuildType = "RelWithDebInfo";
+  separateDebugInfo = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
