From: "Amaan Qureshi" <git@amaanq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf: fix big-endian upb decoding issues
Date: Fri, 13 Mar 2026 04:01:51 +0000
Message-ID: <499461.patch.bb4c90781001@nixpkgs.nixlore.dev>
In-Reply-To: <499461@nixpkgs.nixlore.dev>
References: <499461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499461/commits/bb4c9078100105c75980cd82426d7d37ddcb53aa
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upb wire decoder was missing `_upb_Decoder_MungeInt32` calls for
closed enum values, causing `protoc-gen-upb*` to segfault on big-endian systems.
This commit backports two upstream fixes not yet included in v33.5.
---
 .../protobuf/fix-upb-packed-enum-be.patch     | 22 +++++++++++++++++++
 .../libraries/protobuf/generic.nix            | 11 ++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/libraries/protobuf/fix-upb-packed-enum-be.patch

diff --git a/pkgs/development/libraries/protobuf/fix-upb-packed-enum-be.patch b/pkgs/development/libraries/protobuf/fix-upb-packed-enum-be.patch
new file mode 100644
index 000000000000..e4ce3b891c8e
--- /dev/null
+++ b/pkgs/development/libraries/protobuf/fix-upb-packed-enum-be.patch
@@ -0,0 +1,22 @@
+From 3935d8b9fd740e0ed45fade633ab967baee1dfcc Mon Sep 17 00:00:00 2001
+From: Jonathan Albrecht <jonathan.albrecht@ibm.com>
+Date: Tue, 3 Feb 2026 15:07:37 -0500
+Subject: [PATCH] Fix an endian problem when memcpying in
+ _upb_Decoder_DecodeEnumPacked
+
+---
+ upb/wire/decode.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/upb/wire/decode.c b/upb/wire/decode.c
+index 9b050866b45ea..0810ba3e6116b 100644
+--- a/upb/wire/decode.c
++++ b/upb/wire/decode.c
+@@ -359,6 +359,7 @@ static const char* _upb_Decoder_DecodeEnumPacked(
+       _upb_Decoder_AddEnumValueToUnknown(d, msg, field, &elem);
+       continue;
+     }
++    _upb_Decoder_MungeInt32(&elem);
+     if (_upb_Decoder_Reserve(d, arr, 1)) {
+       out = UPB_PTR_AT(upb_Array_MutableDataPtr(arr),
+                        arr->UPB_PRIVATE(size) * 4, void);
diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
index 2b8ac3fd864c..91e6bc878b01 100644
--- a/pkgs/development/libraries/protobuf/generic.nix
+++ b/pkgs/development/libraries/protobuf/generic.nix
@@ -65,6 +65,17 @@ stdenv.mkDerivation (finalAttrs: {
         hash = "sha256-2/vc4anc+kH7otfLHfBtW8dRowPyObiXZn0+HtQktak=";
       })
     ]
+    ++ lib.optionals (lib.versionAtLeast version "33") [
+      # Fix protoc plugins crashing on big-endian platforms
+      # https://github.com/protocolbuffers/protobuf/pull/25363
+      (fetchpatch {
+        url = "https://github.com/protocolbuffers/protobuf/commit/8282f0f8ecf8b847e5964a308e041ba3b049811c.patch";
+        hash = "sha256-4c/yLuAd29Cxrz6I9F2Lj02lW2bazIcGb+86uxZY7qA=";
+      })
+      # Fix packed enum decoding on big-endian platforms
+      # https://github.com/protocolbuffers/protobuf/pull/25683
+      ./fix-upb-packed-enum-be.patch
+    ]
     ++ lib.optionals (lib.versionAtLeast version "34") [
       # upb linker-array fix for newer toolchains (notably GCC 15):
       # `UPB_linkarr_internal_empty_upb_AllExts` can conflict with extension
