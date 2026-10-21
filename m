From: "comonad" <comonad@a-stable.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-compute-runtime-legacy1: set RUNPATH of the Level Zero driver
Date: Wed, 21 Oct 2026 18:30:31 +0000
Message-ID: <576944.patch.286581d1874c@nixpkgs.nixlore.dev>
In-Reply-To: <576944@nixpkgs.nixlore.dev>
References: <576944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576944/commits/286581d1874ca6e1147bcf74a57196e3f4f25140
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up of https://github.com/NixOS/nixpkgs/pull/575155
---
 pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix b/pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix
index f6a087f79084..ffe68580974d 100644
--- a/pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix
+++ b/pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix
@@ -85,7 +85,8 @@ stdenv.mkDerivation (finalAttrs: {
         stdenv.cc.cc
       ]
     } \
-      $out/lib/intel-opencl/libigdrcl.so
+      $out/lib/intel-opencl/libigdrcl.so \
+      $drivers/lib/libze_intel_gpu.so.1
   '';
 
   passthru.updateScript = gitUpdater {
