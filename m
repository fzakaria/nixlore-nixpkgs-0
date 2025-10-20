From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linuxKernel.kernels.linux_{zen,lqx}: sha256 -> hash
Date: Mon, 20 Oct 2025 13:35:32 +0000
Message-ID: <453868.patch.63614e895658@nixpkgs.nixlore.dev>
In-Reply-To: <453868@nixpkgs.nixlore.dev>
References: <453868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453868/commits/63614e89565850cdae1e6e80b1ff8182266022f8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index e6ec7052f1fc..6023aff110f2 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -18,14 +18,14 @@ let
     zen = {
       version = "6.17.2"; # zen
       suffix = "zen1"; # zen
-      sha256 = "0xb0x8726znk7v39incvdsmqh0plfzyjj4sg0dmbjqlgi2kh560r"; # zen
+      hash = "sha256-GZgCp4iPYrlqA08TKf139AKIq26b2ZjGPtN+Iw7qYHU="; # zen
       isLqx = false;
     };
     # ./update-zen.py lqx
     lqx = {
       version = "6.17.5"; # lqx
       suffix = "lqx1"; # lqx
-      sha256 = "1jgwpxw1h27kphj0rrf1b9dbhj4jlycr6lnykv8dhf3m0p5vjn46"; # lqx
+      hash = "sha256-hli5ywV1ONjQnt5Sk5mnkki4WlrB5QwkvPMIGHi//Mk="; # lqx
       isLqx = true;
     };
   };
@@ -33,7 +33,7 @@ let
     {
       version,
       suffix,
-      sha256,
+      hash,
       isLqx,
     }:
     buildLinux (
@@ -48,7 +48,7 @@ let
           owner = "zen-kernel";
           repo = "zen-kernel";
           rev = "v${version}-${suffix}";
-          inherit sha256;
+          inherit hash;
         };
 
         # This is based on the following sources:
