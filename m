From: "Nguyen Hong Hiep" <syaorancode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladybird: build for baseline CPU instead of native
Date: Thu, 05 Nov 2026 06:57:00 +0000
Message-ID: <583489.patch.06214eb8a187@nixpkgs.nixlore.dev>
In-Reply-To: <583489@nixpkgs.nixlore.dev>
References: <583489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583489/commits/06214eb8a187a00f7e0bde2e16973224b9571632
X-GitHub-Login: justanoobcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream compiles Rust code with -Ctarget-cpu=native unless
ENABLE_CI_BASELINE_CPU is set. The cc-wrapper strips -march=native for
C/C++, but rustc flags are passed through untouched, so binaries built
on Hydra contain instructions of the builder's CPU (e.g. AVX-512) and
crash with SIGILL on machines lacking them.

Setting ENABLE_CI_BASELINE_CPU makes upstream target x86-64-v2 for both
C++ and Rust (armv8.2-a on aarch64).

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/la/ladybird/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index 2530be25e12a..09d783219df5 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -226,6 +226,9 @@ stdenv.mkDerivation (finalAttrs: {
     # Ladybird requires icu 78, but without this flag the default icu
     # from other dependencies gets picked up instead.
     (lib.cmakeFeature "ICU_ROOT" (toString icu78.dev))
+    # Upstream defaults to -Ctarget-cpu=native for Rust, which cc-wrapper
+    # cannot strip; target a portable baseline instead.
+    (lib.cmakeBool "ENABLE_CI_BASELINE_CPU" true)
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     "-DCMAKE_INSTALL_LIBEXECDIR=libexec"
