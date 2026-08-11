From: "Philip Kannegaard Hayes" <philiphayes9@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sgx-psw: 2.30 -> 2.30.1
Date: Tue, 11 Aug 2026 02:19:23 +0000
Message-ID: <551331.patch.a51b7f1f1e00@nixpkgs.nixlore.dev>
In-Reply-To: <551331@nixpkgs.nixlore.dev>
References: <551331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551331/commits/a51b7f1f1e0017688d217589154b34bea07aebff
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sgx/psw/aesm-init-quote-ex-compat.patch   | 26 --------------
 pkgs/os-specific/linux/sgx/psw/default.nix    | 35 +++++++++++--------
 2 files changed, 20 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/sgx/psw/aesm-init-quote-ex-compat.patch

diff --git a/pkgs/os-specific/linux/sgx/psw/aesm-init-quote-ex-compat.patch b/pkgs/os-specific/linux/sgx/psw/aesm-init-quote-ex-compat.patch
deleted file mode 100644
index 7c512206319b..000000000000
--- a/pkgs/os-specific/linux/sgx/psw/aesm-init-quote-ex-compat.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/psw/ae/aesm_service/source/core/ipc/AEInitQuoteExRequest.cpp b/psw/ae/aesm_service/source/core/ipc/AEInitQuoteExRequest.cpp
-index 270f831a..46187b10 100644
---- a/psw/ae/aesm_service/source/core/ipc/AEInitQuoteExRequest.cpp
-+++ b/psw/ae/aesm_service/source/core/ipc/AEInitQuoteExRequest.cpp
-@@ -107,9 +107,6 @@ bool AEInitQuoteExRequest::check()
-         m_request->att_key_id().size() != sizeof(sgx_att_key_id_t))
-         return false;
-
--    if (!m_request->has_buf_size())
--        return false;
--
-     if (m_request->b_pub_key_id())
-     {
-         if (m_request->buf_size() > MAX_PUB_KEY_ID_BUF_SIZE)
-diff --git a/psw/ae/aesm_service/source/core/ipc/messages.proto b/psw/ae/aesm_service/source/core/ipc/messages.proto
-index 20b79fa9..7632079f 100644
---- a/psw/ae/aesm_service/source/core/ipc/messages.proto
-+++ b/psw/ae/aesm_service/source/core/ipc/messages.proto
-@@ -45,7 +45,7 @@ message Request{
-     message InitQuoteExRequest{
-         optional    bytes  att_key_id              = 1;
-         required    bool   b_pub_key_id            = 3;
--        required    uint64 buf_size                = 4;
-+        optional    uint64 buf_size                = 4;
-         optional    uint32 timeout                 = 9;
-     }
diff --git a/pkgs/os-specific/linux/sgx/psw/default.nix b/pkgs/os-specific/linux/sgx/psw/default.nix
index ce6a0ce9c9a7..4b4347b4f92f 100644
--- a/pkgs/os-specific/linux/sgx/psw/default.nix
+++ b/pkgs/os-specific/linux/sgx/psw/default.nix
@@ -20,16 +20,27 @@
 
 let
   # Version as given in se_version.h
-  version = "2.30.100.1";
+  version = "2.30.101.1";
   # Version as used in the Git tag
-  versionTag = "2.30";
+  versionTag = "2.30.1";
+
+  # The 2.30.1 patch release did not update the SDK submodule. On the next
+  # normal release, remove these separate versions and use `version` and
+  # `versionTag` for `sgx-sdk-runtime` again.
+  sdkVersion = "2.30.100.1";
+  sdkVersionTag = "2.30";
 
   # Pre-built Intel-signed Architectural Enclaves (AE). They help run user
   # application enclaves, verify launch policies, produce remote attestation
   # quotes, and do platform certification.
-  ae.prebuilt = fetchurl {
-    url = "https://download.01.org/intel-sgx/sgx-linux/${versionTag}/prebuilt_ae_${versionTag}.tar.gz";
-    hash = "sha256-Hcz1dtFJFj3LHfs35CQSObmyV4zC2PLzj42bvaLuylQ=";
+  ae = {
+    # The 2.30.1 patch release reuses the 2.30 prebuilt enclaves. On the next
+    # normal release, remove this separate version and use `versionTag` again.
+    version = "2.30";
+    prebuilt = fetchurl {
+      url = "https://download.01.org/intel-sgx/sgx-linux/${ae.version}/prebuilt_ae_${ae.version}.tar.gz";
+      hash = "sha256-Hcz1dtFJFj3LHfs35CQSObmyV4zC2PLzj42bvaLuylQ=";
+    };
   };
 
   # DCAP (Data Center Attestation Primitives) platform enclaves and pre-built
@@ -74,12 +85,12 @@ let
   # 1 min.
   sgx-sdk-runtime = stdenv.mkDerivation {
     pname = "sgx-sdk-runtime";
-    inherit version;
+    version = sdkVersion;
 
     src = fetchFromGitHub {
       owner = "intel";
       repo = "confidential-computing.sgx.sdk";
-      tag = "sgx_${versionTag}";
+      tag = "sgx_${sdkVersionTag}";
       hash = "sha256-wbozHPlHOQ8lgc2hDWPML+cKp+WlupE7Wtjnurc23tM=";
     };
 
@@ -131,7 +142,7 @@ let
       ln -s lib $out/lib64
 
       substitute common/buildenv.mk $out/buildenv.mk \
-        --replace-fail '@SDK_PKG_VERSION@' '${version}'
+        --replace-fail '@SDK_PKG_VERSION@' '${sdkVersion}'
 
       runHook postInstall
     '';
@@ -146,7 +157,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "intel";
     repo = "confidential-computing.sgx";
     tag = "sgx_${finalAttrs.versionTag}";
-    hash = "sha256-YYbE1QJTPumyXbpmWEKO+mn/MvGOlhdOvXkInYpr1WY=";
+    hash = "sha256-xmCVKbLkLZLizXstvm9QEbk8PKre6rsg6lExeDfkz8M=";
   };
 
   # Extract Intel-provided pre-built enclaves, libs, and subrepos
@@ -178,12 +189,6 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   patches = [
-    # Maintain backwards compat with pre-v2.30 clients, which omit `buf_size`
-    # when no public key ID buffer is requested.
-    #
-    # See PR upstream: https://github.com/intel/confidential-computing.sgx/pull/1107
-    ./aesm-init-quote-ex-compat.patch
-
     # This patch disables mtime in bundled zip file for reproducible builds.
     #
     # Context: The `aesm_service` binary depends on a vendored library called
