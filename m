From: "david" <david@samb.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ryzen-smu: fix builds for non-gcc kernels
Date: Mon, 18 May 2026 14:02:19 +0000
Message-ID: <521588.patch.41ca33eeb8ed@nixpkgs.nixlore.dev>
In-Reply-To: <521588@nixpkgs.nixlore.dev>
References: <521588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521588/commits/41ca33eeb8edeceb1b3071b296a259b5d28bddda
X-GitHub-Login: dmun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ryzen-smu/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/ryzen-smu/default.nix b/pkgs/os-specific/linux/ryzen-smu/default.nix
index e8a47cc94770..5551aa798ac3 100644
--- a/pkgs/os-specific/linux/ryzen-smu/default.nix
+++ b/pkgs/os-specific/linux/ryzen-smu/default.nix
@@ -24,6 +24,7 @@ let
 
     makeFlags = [
       "-C userspace"
+      "CC=${stdenv.cc.targetPrefix}cc"
     ];
 
     installPhase = ''
@@ -46,6 +47,7 @@ stdenv.mkDerivation {
   makeFlags = [
     "TARGET=${kernel.modDirVersion}"
     "KERNEL_BUILD=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "CC=${stdenv.cc.targetPrefix}cc"
   ];
 
   installPhase = ''
