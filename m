From: "definfo" <hjsdbb1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocaml: fix build with gcc15 for version < 4.14
Date: Mon, 29 Dec 2025 05:34:58 +0000
Message-ID: <474970.patch.4422c78d20b4@nixpkgs.nixlore.dev>
In-Reply-To: <474970@nixpkgs.nixlore.dev>
References: <474970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474970/commits/4422c78d20b45b95bd35381659be8177cfcad01f
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://hydra.nixos.org/build/316546402/nixlog/1

(and several packages relying on ocaml < 4.14 beside coq_8_15)
---
 pkgs/development/compilers/ocaml/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/ocaml/generic.nix b/pkgs/development/compilers/ocaml/generic.nix
index 4a66393946b2..491d11615c9f 100644
--- a/pkgs/development/compilers/ocaml/generic.nix
+++ b/pkgs/development/compilers/ocaml/generic.nix
@@ -118,6 +118,8 @@ stdenv.mkDerivation (
       ++ optional noNakedPointers (flags "--disable-naked-pointers" "-no-naked-pointers");
     dontAddStaticConfigureFlags = lib.versionOlder version "4.08";
 
+    env.NIX_CFLAGS_COMPILE = optionalString (lib.versionOlder version "4.14") "-std=gnu11";
+
     # on aarch64-darwin using --host and --target causes the build to invoke
     # `aarch64-apple-darwin-clang` while using assembler. However, such binary
     # does not exist. So, disable these configure flags on `aarch64-darwin`.
