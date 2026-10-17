From: "Katsumi Takeuchi" <contact@recutita.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-oneapi-toolkit: drop fortify from device code
Date: Sat, 17 Oct 2026 07:13:19 +0000
Message-ID: <575156.patch.b397417cd8a0@nixpkgs.nixlore.dev>
In-Reply-To: <575156@nixpkgs.nixlore.dev>
References: <575156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575156/commits/b397417cd8a038d2254e815976834d9ac58d4374
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With fortify, glibc headers turn memcpy and similar calls into
__memcpy_chk and friends, also in device code. The GPU driver has no
such functions, so it fails to compile the kernels at runtime with
"unresolved external symbol __memcpy_chk".

Undefine _FORTIFY_SOURCE for device compilations only, with
-Xarch_device. cc-cflags come after the -D_FORTIFY_SOURCE added by
cc-wrapper, so the -U takes effect there, and host code keeps fortify.

Assisted-by: Claude Code with Opus 5.5 medium
---
 pkgs/by-name/in/intel-oneapi-toolkit/stdenv.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/in/intel-oneapi-toolkit/stdenv.nix b/pkgs/by-name/in/intel-oneapi-toolkit/stdenv.nix
index dd14dfa7bd3e..363ef33e72d8 100644
--- a/pkgs/by-name/in/intel-oneapi-toolkit/stdenv.nix
+++ b/pkgs/by-name/in/intel-oneapi-toolkit/stdenv.nix
@@ -57,6 +57,9 @@ let
       echo "export CC=\"$out/bin/icx\"" >> $out/nix-support/setup-hook
 
       echo "export ONEAPI_ROOT=\"${kit}\"" >> $out/nix-support/setup-hook
+
+      # Drop fortify from device code only: GPUs lack __memcpy_chk and friends.
+      echo "--start-no-unused-arguments -Xarch_device -U_FORTIFY_SOURCE --end-no-unused-arguments" >> $out/nix-support/cc-cflags
     '';
   };
 in
