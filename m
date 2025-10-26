From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] servo: add libcxx lib for darwin
Date: Sun, 26 Oct 2025 08:52:40 +0000
Message-ID: <455758.patch.f219254438c3@nixpkgs.nixlore.dev>
In-Reply-To: <455758@nixpkgs.nixlore.dev>
References: <455758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455758/commits/f219254438c3fee61f4fe45c697484f401f5e742
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/servo/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
index a07aee490224..c7801c7f0867 100644
--- a/pkgs/by-name/se/servo/package.nix
+++ b/pkgs/by-name/se/servo/package.nix
@@ -165,6 +165,7 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } {
       "-I${lib.getInclude clangStdenv.cc.libcxx}/include/c++/v1"
     ]
   );
+  env.NIX_LDFLAGS = lib.optionalString clangStdenv.hostPlatform.isDarwin "-L${lib.getLib clangStdenv.cc.libcxx}/lib";
 
   # copy resources into `$out` to be used during runtime
   # link runtime libraries
