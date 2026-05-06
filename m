From: "Josh Marshall" <joshua.r.marshall.1991@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbpf: Update to use v1.7.0
Date: Wed, 06 May 2026 00:57:38 +0000
Message-ID: <517090.patch.1dfd273fecc5@nixpkgs.nixlore.dev>
In-Reply-To: <517090@nixpkgs.nixlore.dev>
References: <517090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517090/commits/1dfd273fecc52086a3dfcf6f91f0f26debc729c0
X-GitHub-Login: anadon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating to use version 1.7.0.  This is important because it includes a guard for `bpf_stream_vprintk()` which is defined in "vmlinux.h" and the "vmlinux.h" one is considered better practice to use with modern CO-RE practice.
---
 pkgs/os-specific/linux/libbpf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/libbpf/default.nix b/pkgs/os-specific/linux/libbpf/default.nix
index 956fe3e37b9d..c57ea5548a44 100644
--- a/pkgs/os-specific/linux/libbpf/default.nix
+++ b/pkgs/os-specific/linux/libbpf/default.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libbpf";
-  version = "1.6.3";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "libbpf";
