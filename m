From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] chromium: fix building M140 with Rust <1.89
Date: Tue, 09 Sep 2025 12:18:35 +0000
Message-ID: <441448.patch.fd89e235b895@nixpkgs.nixlore.dev>
In-Reply-To: <441448@nixpkgs.nixlore.dev>
References: <441448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441448/commits/fd89e235b89571ad4a487855596f7e0a091f214c
X-GitHub-Login: timothyklim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the following error when building with Rust 1.86:

~~~
[3590/11530] LINK ./root_store_tool
FAILED: root_store_tool
"python3" "../../build/toolchain/gcc_link_wrapper.py" --output="./root_store_tool" [...]
ld.lld: error: undefined symbol: __rust_no_alloc_shim_is_unstable
~~~
---
 .../networking/browsers/chromium/common.nix          | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 246914774822..c3cbe65e9ef3 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -533,6 +533,18 @@ let
       # preventing compilations of chromium with versions below their intended version, not about running the very
       # exact version or even running a newer version.
       ./patches/chromium-136-nodejs-assert-minimal-version-instead-of-exact-match.patch
+    ]
+    ++ lib.optionals (chromiumVersionAtLeast "140") [
+      # Fix building with too old Rust (< 1.89)
+      # ld.lld: error: undefined symbol: __rust_no_alloc_shim_is_unstable
+      (fetchpatch {
+        name = "revert-rust-Remove__rust_no_alloc_shim_is_unstable.patch";
+        # https://chromium-review.googlesource.com/c/chromium/src/+/6686150
+        url = "https://chromium.googlesource.com/chromium/src/+/8393b61ba876c8e1614275c97767f9b06b889f48^!?format=TEXT";
+        decode = "base64 -d";
+        revert = true;
+        hash = "sha256-qDrqZKj8b3F0pAiPREDmcXYIEOaFoSIQOkT+lzKJglg=";
+      })
     ];
 
     postPatch =
