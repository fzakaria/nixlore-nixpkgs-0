From: =?utf-8?q?Andr=C3=A1s_So=C3=B3s?= <soos.andras2001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet-vmr: correct the broken platform entry
Date: Sun, 16 Nov 2025 12:21:19 +0000
Message-ID: <462215.patch.310f3144dc14@nixpkgs.nixlore.dev>
In-Reply-To: <462215@nixpkgs.nixlore.dev>
References: <462215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462215/commits/310f3144dc14b941fae1d9e5eddbd6e8a1913e2f
X-GitHub-Login: aadnrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rosetta usage would imply the package should be broken on Apple Silicon.
---
 pkgs/development/compilers/dotnet/vmr.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
index 5e14f6cdd0f5..27da7fee02bc 100644
--- a/pkgs/development/compilers/dotnet/vmr.nix
+++ b/pkgs/development/compilers/dotnet/vmr.nix
@@ -514,6 +514,6 @@ stdenv.mkDerivation rec {
     ];
     # build deadlocks intermittently on rosetta
     # https://github.com/dotnet/runtime/issues/111628
-    broken = stdenv.hostPlatform.system == "x86_64-darwin";
+    broken = stdenv.hostPlatform.system == "aarch64-darwin";
   };
 }
