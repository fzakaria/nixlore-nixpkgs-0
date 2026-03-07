From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgcc: turn off executable stack
Date: Sat, 07 Mar 2026 19:53:52 +0000
Message-ID: <497678.patch.964966fbdf77@nixpkgs.nixlore.dev>
In-Reply-To: <497678@nixpkgs.nixlore.dev>
References: <497678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497678/commits/964966fbdf77668a4c8e59bec713f2bc67d2602b
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since glibc version 2.41 loading of shared objects with executable stack
is not allowed.

From glibc 2.41 release notes (https://lists.gnu.org/archive/html/info-gnu/2025-01/msg00014.html):

> dlopen and dlmopen no longer make the stack executable if a shared
> library requires it, either implicitly because of a missing GNU_STACK
> ELF header (and default ABI permission having the executable bit set)
> or explicitly because of the executable bit in GNU_STACK, and the
> stack is not already executable.  Instead, loading such objects will
> fail.

See-also: https://github.com/NixOS/nixpkgs/issues/495182
---
 pkgs/development/libraries/gcc/libgcc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/gcc/libgcc/default.nix b/pkgs/development/libraries/gcc/libgcc/default.nix
index b3da44bbf1c6..abfb8cc5df4d 100644
--- a/pkgs/development/libraries/gcc/libgcc/default.nix
+++ b/pkgs/development/libraries/gcc/libgcc/default.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "libgcc";
   inherit (gcc.cc) src version;
 
+  env.NIX_LDFLAGS = "-z,noexecstack";
+
   outputs = [
     "out"
     "dev"
