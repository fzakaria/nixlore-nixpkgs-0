From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rustPlatform.cargoSetupHook: force system lib for shaderc-sys
Date: Sun, 08 Nov 2026 17:27:18 +0000
Message-ID: <585015.patch.ee79120ecf4e@nixpkgs.nixlore.dev>
In-Reply-To: <585015@nixpkgs.nixlore.dev>
References: <585015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585015/commits/ee79120ecf4e70f5618f43233d3f93f99448e06f
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example consumers of shaderc-sys are wayvr, veloren or oculante.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/build-support/rust/hooks/cargo-setup-hook.sh | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
index 6cafeef0e3d1..6aaee104b493 100644
--- a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
@@ -146,6 +146,11 @@ cargoUseSystemLibs() {
 
   # https://github.com/tikv/jemallocator/blob/a181911517adff5331e43dfd9804086f7c392a25/jemalloc-sys/build.rs#L132
   export JEMALLOC_OVERRIDE="${JEMALLOC_OVERRIDE:-"$sentinel_dir/lib/libjemalloc"}"
+
+  # https://github.com/google/shaderc-rs/blob/78e480d4ef3471b0ddec5ff093c52fdcdd90cadf/shaderc-sys/build/build.rs#L204-L205
+  # Note that this does not prevent shaderc from being built, as the presence
+  # of CARGO_FEATURE_BUILD_FROM_SOURCE takes precedence
+  export SHADERC_LIB_DIR="${SHADERC_LIB_DIR:-"$sentinel_dir/lib/shaderc"}"
 }
 
 # Cargo defaults to one job per host CPU. Limit builds that invoke Cargo
