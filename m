From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mesa: enable intel-rt unconditionally (via mesonAutoFeatures)
Date: Wed, 16 Jul 2025 17:07:05 +0000
Message-ID: <425843.patch.5948e30f9383@nixpkgs.nixlore.dev>
In-Reply-To: <425843@nixpkgs.nixlore.dev>
References: <425843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425843/commits/5948e30f9383600199842e745d3737876f0ba978
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds on non-x86 now.
---
 pkgs/development/libraries/mesa/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index b4883d504b09..dda679c7679e 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -218,9 +218,6 @@ stdenv.mkDerivation {
     # is ignored when freedreno is not being built.
     (lib.mesonOption "freedreno-kmds" "msm,kgsl,virtio,wsl")
 
-    # Enable Intel RT stuff when available
-    (lib.mesonEnable "intel-rt" stdenv.hostPlatform.isx86_64)
-
     # Required for OpenCL
     (lib.mesonOption "clang-libdir" "${lib.getLib llvmPackages.clang-unwrapped}/lib")
 
