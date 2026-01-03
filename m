From: "Jiajie Chen" <c@jia.je>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ecl: only apply gcc15 compat patches for gcc
Date: Sat, 03 Jan 2026 04:52:58 +0000
Message-ID: <476503.patch.e3dd4d0319cf@nixpkgs.nixlore.dev>
In-Reply-To: <476503@nixpkgs.nixlore.dev>
References: <476503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476503/commits/e3dd4d0319cfddabbe615775b23ac709763b5e71
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because the default C version of clang is not synchronized with gcc, to
avoid further propagation of overriding CFLAGS to downstream packages,
only apply gcc15 compat patches when the compiler is gcc. Therefore, it
can be compiled with clang as well.

Follow up for pr #476147.

Co-authored-by: Aleksana <me@aleksana.moe>
---
 pkgs/development/compilers/ecl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/ecl/default.nix b/pkgs/development/compilers/ecl/default.nix
index 9d42368f724d..9f7394d52ab6 100644
--- a/pkgs/development/compilers/ecl/default.nix
+++ b/pkgs/development/compilers/ecl/default.nix
@@ -56,6 +56,8 @@ stdenv.mkDerivation rec {
       url = "https://raw.githubusercontent.com/sagemath/sage/9.2/build/pkgs/ecl/patches/write_error.patch";
       sha256 = "0hfxacpgn4919hg0mn4wf4m8r7y592r4gw7aqfnva7sckxi6w089";
     })
+  ]
+  ++ lib.optionals stdenv.cc.isGNU [
     # Fix gcc15 compat for downstream packages e.g. sage
     # error: ‘bool’ cannot be defined via ‘typedef’
     (fetchpatch {
