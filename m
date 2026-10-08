From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] chromium: unbreak M155 on `aarch64-linux`
Date: Thu, 08 Oct 2026 14:40:31 +0000
Message-ID: <571753.patch.1a46343d0920@nixpkgs.nixlore.dev>
In-Reply-To: <571753@nixpkgs.nixlore.dev>
References: <571753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571753/commits/1a46343d0920737474371bc1e80e3e1e1dc61a27
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Raito Bezarius <masterancpp@gmail.com>
Not-cherry-picked-because: build failure is specific to 26.05
---
 .../networking/browsers/chromium/common.nix            | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index eda239cad421..cd5f9af13c1d 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -1193,6 +1193,16 @@ let
         use_typescript_go = false;
         devtools_use_typescript_go = false;
       }
+      // lib.optionalAttrs (chromiumVersionAtLeast "155" && stdenv.hostPlatform.isAarch64) {
+        # [48126/57357] LINK ./code_cache_generator
+        # FAILED: [code=1] code_cache_generator
+        # "python3" "../../build/toolchain/gcc_link_wrapper.py" --output="./code_cache_generator" -- clang++ [...]
+        # ld.lld: error: undefined symbol: __arm_get_current_vg
+        # >>> referenced by scale_sme.cc
+        # >>>               obj/third_party/libyuv/code_cache_generator.lto.libyuv_sme.a(scale_sme.o at 260).o:(ScaleRowDown2_SME)
+        # [...]
+        libyuv_use_sme = false;
+      }
       // lib.optionalAttrs ungoogled (lib.importTOML ./ungoogled-flags.toml)
       // (extraAttrs.gnFlags or { })
     );
