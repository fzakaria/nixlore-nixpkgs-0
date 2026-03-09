From: "Levi Zim" <rsworktech@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] tracexec: drop riscv64 specialisation
Date: Mon, 09 Mar 2026 14:38:11 +0000
Message-ID: <498244.patch.9bbd356ff807@nixpkgs.nixlore.dev>
In-Reply-To: <498244@nixpkgs.nixlore.dev>
References: <498244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498244/commits/9bbd356ff807f5d90db463bb310497fd3d2ac9f9
X-GitHub-Login: kxxt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tracexec no longer depends on seccompiler.
It uses libsecomp which supports riscv64.
---
 pkgs/by-name/tr/tracexec/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/tr/tracexec/package.nix b/pkgs/by-name/tr/tracexec/package.nix
index f44f3f8ef68e..78aaffcff33a 100644
--- a/pkgs/by-name/tr/tracexec/package.nix
+++ b/pkgs/by-name/tr/tracexec/package.nix
@@ -44,11 +44,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoBuildFlags = [
     "--no-default-features"
     "--features=recommended"
-  ]
-  # Remove RiscV64 specialisation when this is fixed:
-  # * https://github.com/NixOS/nixpkgs/pull/310158#pullrequestreview-2046944158
-  # * https://github.com/rust-vmm/seccompiler/pull/72
-  ++ lib.optional stdenv.hostPlatform.isRiscV64 "--no-default-features";
+  ];
 
   preBuild = ''
     sed -i '1ino-clearly-defined = true' about.toml  # disable network requests
