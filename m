From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] rocmPackages.clr: backport cmake_minimum_required patch
Date: Thu, 24 Jul 2025 02:19:45 +0000
Message-ID: <427944.patch.3ac14a6e49de@nixpkgs.nixlore.dev>
In-Reply-To: <427944@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944/commits/3ac14a6e49de790dfb2f2ffed222e441063e2508
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will be required for CMake 4 bump which is hopefully happening in nixpkgs soon
---
 pkgs/development/rocm-modules/6/clr/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/rocm-modules/6/clr/default.nix b/pkgs/development/rocm-modules/6/clr/default.nix
index 706825847159..15c742fc4b70 100644
--- a/pkgs/development/rocm-modules/6/clr/default.nix
+++ b/pkgs/development/rocm-modules/6/clr/default.nix
@@ -144,6 +144,12 @@ stdenv.mkDerivation (finalAttrs: {
       sha256 = "sha256-nStJ22B/CM0fzQTvYjbHDbQt0GlE8DXxVK+UDU9BAx4=";
       url = "https://github.com/ROCm/clr/commit/21d764518363d74187deaef2e66c1a127bc5aa64.patch";
     })
+    (fetchpatch {
+      # CMake 4 compat
+      # [PATCH] SWDEV-509213 - make cmake_minimum_required consistent across clr
+      url = "https://github.com/ROCm/clr/commit/fcaefe97b862afe12aaac0147f1004e6dc595fce.patch";
+      hash = "sha256-hRZXbASbIOOETe+T4mDyyiRWLXd6RDKRieN2ns1w/rs=";
+    })
   ];
 
   postPatch = ''
