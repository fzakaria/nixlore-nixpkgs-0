From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux: set CXX for consistency
Date: Mon, 02 Feb 2026 14:49:34 +0000
Message-ID: <486298.patch.957c0e52c8ad@nixpkgs.nixlore.dev>
In-Reply-To: <486298@nixpkgs.nixlore.dev>
References: <486298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486298/commits/957c0e52c8ada66523909d17eed7c4abd127262e
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We set CC but not CXX. This is not an issue for the Linux kernel
itself, because it doesn't use C++. It does avoid a potential
problem for modules that use C++, though.
---
 pkgs/os-specific/linux/kernel/common-flags.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/common-flags.nix b/pkgs/os-specific/linux/kernel/common-flags.nix
index 410a112825ee..d0e6829c96c6 100644
--- a/pkgs/os-specific/linux/kernel/common-flags.nix
+++ b/pkgs/os-specific/linux/kernel/common-flags.nix
@@ -6,9 +6,17 @@
 }:
 # Absolute paths for compilers avoid any PATH-clobbering issues.
 [
-  #
-  # We use the unwrapped compiler, because the clang-wrapper doesn't like -target.
+  # We use the unwrapped compiler, because the clang-wrapper doesn't
+  # like -target. For consistency, we also use it for GCC.
   "CC=${lib.getExe stdenv.cc.cc}"
+  # Avoid potential hard-to-debug linking issues by setting the C++
+  # compiler as well. It is not used by the Linux kernel, but can be
+  # used by modules. This avoids linking object files built with
+  # wrapped and unwrapped compilers.
+  #
+  # Besides clang, all C++ compilers we have, seem to offer g++, so we
+  # can simplify the check here.
+  "CXX=${lib.getExe' stdenv.cc.cc (if stdenv.cc.isClang then "clang++" else "g++")}"
   # The wrapper for ld.lld breaks linking the kernel. We use the unwrapped linker as workaround. See:
   # https://github.com/NixOS/nixpkgs/issues/321667
   "LD=${lib.getExe' stdenv.cc.bintools.bintools "${stdenv.cc.targetPrefix}ld"}"
