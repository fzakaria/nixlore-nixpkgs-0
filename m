From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xf86-video-amdgpu: fix 'undefined symbol: glamor_egl_init_textured_pixmap' (#483585)
Date: Thu, 29 Jan 2026 00:53:53 +0000
Message-ID: <484928.patch.8ea5a11d5579@nixpkgs.nixlore.dev>
In-Reply-To: <484928@nixpkgs.nixlore.dev>
References: <484928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484928/commits/8ea5a11d5579eb8d44494b02e9f5d6f600055739
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xf86-video-amdgpu/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/xf/xf86-video-amdgpu/package.nix b/pkgs/by-name/xf/xf86-video-amdgpu/package.nix
index a2eef5f5729b..b24c3c3222f7 100644
--- a/pkgs/by-name/xf/xf86-video-amdgpu/package.nix
+++ b/pkgs/by-name/xf/xf86-video-amdgpu/package.nix
@@ -26,6 +26,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-7dLoKxBbE98FjADTYjjwj6OafJdecAkOCMRcYUYuYV4=";
   };
 
+  # fixes https://github.com/NixOS/nixpkgs/issues/483585 aka https://gitlab.freedesktop.org/xorg/driver/xf86-video-amdgpu/-/issues/8
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
