From: "FlameFlag" <git@ps1.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iverilog: fix Darwin build by setting `-std=gnu17`
Date: Sun, 19 Apr 2026 16:31:03 +0000
Message-ID: <511486.patch.c2877ec5cc04@nixpkgs.nixlore.dev>
In-Reply-To: <511486@nixpkgs.nixlore.dev>
References: <511486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511486/commits/c2877ec5cc048e73283c749ff4dfecb5d6acb3d8
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refs: https://github.com/NixOS/nixpkgs/issues/511329
---
 pkgs/by-name/iv/iverilog/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/iv/iverilog/package.nix b/pkgs/by-name/iv/iverilog/package.nix
index 0d694260f537..c32744a4d55d 100644
--- a/pkgs/by-name/iv/iverilog/package.nix
+++ b/pkgs/by-name/iv/iverilog/package.nix
@@ -51,6 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   preConfigure = "sh autoconf.sh";
 
+  configureFlags = [ "CFLAGS=-std=gnu17" ];
+
   enableParallelBuilding = true;
 
   # NOTE(jleightcap): the `make check` target only runs a "Hello, World"-esque sanity check.
