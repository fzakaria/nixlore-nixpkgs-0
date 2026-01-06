From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-sdk-for-cpp: use finalAttrs.src.name for sourceRoot
Date: Tue, 06 Jan 2026 16:31:58 +0000
Message-ID: <477487.patch.8168ad965d87@nixpkgs.nixlore.dev>
In-Reply-To: <477487@nixpkgs.nixlore.dev>
References: <477487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477487/commits/8168ad965d8732da27a882895c5997694504e7fd
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/azure-sdk-for-cpp/core-amqp.nix      | 2 +-
 .../libraries/azure-sdk-for-cpp/core-tracing-opentelemetry.nix  | 2 +-
 pkgs/development/libraries/azure-sdk-for-cpp/core.nix           | 2 +-
 pkgs/development/libraries/azure-sdk-for-cpp/data-tables.nix    | 2 +-
 pkgs/development/libraries/azure-sdk-for-cpp/identity.nix       | 2 +-
 .../messaging-eventhubs-checkpointstore-blob.nix                | 2 +-
 .../libraries/azure-sdk-for-cpp/messaging-eventhubs.nix         | 2 +-
 .../libraries/azure-sdk-for-cpp/security-attestation.nix        | 2 +-
 .../azure-sdk-for-cpp/security-keyvault-administration.nix      | 2 +-
 .../azure-sdk-for-cpp/security-keyvault-certificates.nix        | 2 +-
 .../libraries/azure-sdk-for-cpp/security-keyvault-keys.nix      | 2 +-
 .../libraries/azure-sdk-for-cpp/security-keyvault-secrets.nix   | 2 +-
 pkgs/development/libraries/azure-sdk-for-cpp/storage-blobs.nix  | 2 +-
 pkgs/development/libraries/azure-sdk-for-cpp/storage-common.nix | 2 +-
 .../libraries/azure-sdk-for-cpp/storage-files-datalake.nix      | 2 +-
 .../libraries/azure-sdk-for-cpp/storage-files-shares.nix        | 2 +-
 pkgs/development/libraries/azure-sdk-for-cpp/storage-queues.nix | 2 +-
 17 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/core-amqp.nix b/pkgs/development/libraries/azure-sdk-for-cpp/core-amqp.nix
index c6cfa768a58d..e22699c64e31 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/core-amqp.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/core-amqp.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "azure-core-amqp_1.0.0-beta.11";
     hash = "sha256-MQsz5Dmv1BwfUaN1VXMC3hPdMHihlgOBaukp5wgTNJc=";
   };
-  sourceRoot = "source/sdk/core/azure-core-amqp";
+  sourceRoot = "${finalAttrs.src.name}/sdk/core/azure-core-amqp";
 
   postPatch = ''
     sed -i '/CMAKE_CXX_STANDARD/d' CMakeLists.txt
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/core-tracing-opentelemetry.nix b/pkgs/development/libraries/azure-sdk-for-cpp/core-tracing-opentelemetry.nix
index 6977e8f144cd..c2da2a7b822e 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/core-tracing-opentelemetry.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/core-tracing-opentelemetry.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "azure-core-tracing-opentelemetry_1.0.0-beta.4";
     hash = "sha256-3PqHpoi7zlTUYJ4A4APKp2yPg9nVwgGiyOZ+bng4Crk=";
   };
-  sourceRoot = "source/sdk/core/azure-core-tracing-opentelemetry";
+  sourceRoot = "${finalAttrs.src.name}/sdk/core/azure-core-tracing-opentelemetry";
 
   postPatch = ''
     sed -i '/CMAKE_CXX_STANDARD/d' CMakeLists.txt
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/core.nix b/pkgs/development/libraries/azure-sdk-for-cpp/core.nix
index 3d3faf8f2310..a9b2ca39ac43 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/core.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/core.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "azure-core_1.16.1";
     hash = "sha256-gMINz3bH80l0QYX3iKJlL962WIMujR1wuN+t4t7g7qg=";
   };
-  sourceRoot = "source/sdk/core/azure-core";
+  sourceRoot = "${finalAttrs.src.name}/sdk/core/azure-core";
 
   postPatch = ''
     sed -i '/CMAKE_CXX_STANDARD/d' CMakeLists.txt
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/data-tables.nix b/pkgs/development/libraries/azure-sdk-for-cpp/data-tables.nix
index 4a5e468b04c2..8b0965d4d592 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/data-tables.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/data-tables.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "azure-data-tables_1.0.0-beta.6";
     hash = "sha256-gfkjoA16UP6ToIueYPfhQFh+LEhlVtvTk3qRJoHR5OY=";
   };
-  sourceRoot = "source/sdk/tables/azure-data-tables";
+  sourceRoot = "${finalAttrs.src.name}/sdk/tables/azure-data-tables";
 
   postPatch = ''
     sed -i '/CMAKE_CXX_STANDARD/d' CMakeLists.txt
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/identity.nix b/pkgs/development/libraries/azure-sdk-for-cpp/identity.nix
index 5e32b14dbe7c..266375e6664c 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/identity.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/identity.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "azure-identity_1.13.2";
     hash = "sha256-864fU7BkVWXE0vVEYniXQUbrNRvLhhv6aR3wwdnjbQo=";
   };
-  sourceRoot = "source/sdk/identity/azure-identity";
+  sourceRoot = "${finalAttrs.src.name}/sdk/identity/azure-identity";
 
   postPatch = ''
     sed -i '/CMAKE_CXX_STANDARD/d' CMakeLists.txt
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/messaging-eventhubs-checkpointstore-blob.nix b/pkgs/development/libraries/azure-sdk-for-cpp/messaging-eventhubs-checkpointstore-blob.nix
index c13839413b9b..37996d39c380 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/messaging-eventhubs-checkpointstore-blob.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/messaging-eventhubs-checkpointstore-blob.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "azure-messaging-eventhubs-checkpointstore-blob_1.0.0-beta.1";
     hash = "sha256-487IwzlxnKd09ztf9NQESbp/kZzsT18JXKgMwsG5W/Y=";
   };
-  sourceRoot = "source/sdk/eventhubs/azure-messaging-eventhubs-checkpointstore-blob";
+  sourceRoot = "${finalAttrs.src.name}/sdk/eventhubs/azure-messaging-eventhubs-checkpointstore-blob";
 
   postPatch = ''
     sed -i '/CMAKE_CXX_STANDARD/d' CMakeLists.txt
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/messaging-eventhubs.nix b/pkgs/development/libraries/azure-sdk-for-cpp/messaging-eventhubs.nix
index 53f90ed64848..d86a9ce4a48b 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/messaging-eventhubs.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/messaging-eventhubs.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "azure-messaging-eventhubs_1.0.0-beta.10";
     hash = "sha256-qGYfvRFnesI+oIp3jCRo53v66aR2qrcummSNpc5sCOw=";
   };
-  sourceRoot = "source/sdk/eventhubs/azure-messaging-eventhubs";
+  sourceRoot = "${finalAttrs.src.name}/sdk/eventhubs/azure-messaging-eventhubs";
 
   postPatch = ''
     sed -i '/CMAKE_CXX_STANDARD/d' CMakeLists.txt
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/security-attestation.nix b/pkgs/development/libraries/azure-sdk-for-cpp/security-attestation.nix
index bc30ed100f4d..94f861247c1a 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/security-attestation.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/security-attestation.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "azure-security-attestation_1.1.0";
     hash = "sha256-RXCMB7MMIe5x5YgMAqAf306E/1vuRXweAlN5uDHumjA=";
   };
-  sourceRoot = "source/sdk/attestation/azure-security-attestation";
+  sourceRoot = "${finalAttrs.src.name}/sdk/attestation/azure-security-attestation";
 
   postPatch = ''
     sed -i '/CMAKE_CXX_STANDARD/d' CMakeLists.txt
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-administration.nix b/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-administration.nix
index a5aabce2b0e3..4980953c0e85 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-administration.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-administration.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "azure-security-keyvault-administration_4.0.0-beta.5";
     hash = "sha256-EaiJ2Q6c1VsL+RRF0MvS8jdcHwrKLeTJ0fBlySFt/+w=";
   };
-  sourceRoot = "source/sdk/keyvault/azure-security-keyvault-administration";
+  sourceRoot = "${finalAttrs.src.name}/sdk/keyvault/azure-security-keyvault-administration";
 
   postPatch = ''
     sed -i '/CMAKE_CXX_STANDARD/d' CMakeLists.txt
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-certificates.nix b/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-certificates.nix
index d3282397f0d5..d2d0708f8fdf 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-certificates.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-certificates.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "azure-security-keyvault-certificates_4.3.0-beta.4";
     hash = "sha256-6LvqeSqSz5oDxXoR/vD7Pbxc2ksQflFhIrN7DzmMoaE=";
   };
-  sourceRoot = "source/sdk/keyvault/azure-security-keyvault-certificates";
+  sourceRoot = "${finalAttrs.src.name}/sdk/keyvault/azure-security-keyvault-certificates";
 
   postPatch = ''
     sed -i '/CMAKE_CXX_STANDARD/d' CMakeLists.txt
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-keys.nix b/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-keys.nix
index c11a3b284d33..316fa8b0159f 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-keys.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-keys.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "azure-security-keyvault-keys_4.5.0-beta.3";
     hash = "sha256-NSstk0cpgWBOhi50eiFSHDYiJjel2a4l8xxgfIPKSsU=";
   };
-  sourceRoot = "source/sdk/keyvault/azure-security-keyvault-keys";
+  sourceRoot = "${finalAttrs.src.name}/sdk/keyvault/azure-security-keyvault-keys";
 
   postPatch = ''
     sed -i '/CMAKE_CXX_STANDARD/d' CMakeLists.txt
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-secrets.nix b/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-secrets.nix
index 9e8da96a0490..9497cff4d0f4 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-secrets.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-secrets.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "azure-security-keyvault-secrets_4.3.0-beta.4";
     hash = "sha256-NSstk0cpgWBOhi50eiFSHDYiJjel2a4l8xxgfIPKSsU=";
   };
-  sourceRoot = "source/sdk/keyvault/azure-security-keyvault-secrets";
+  sourceRoot = "${finalAttrs.src.name}/sdk/keyvault/azure-security-keyvault-secrets";
 
   postPatch = ''
     sed -i '/CMAKE_CXX_STANDARD/d' CMakeLists.txt
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/storage-blobs.nix b/pkgs/development/libraries/azure-sdk-for-cpp/storage-blobs.nix
index 9e338ee0f427..79b8131b1d06 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/storage-blobs.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/storage-blobs.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "azure-storage-blobs_12.15.0";
     hash = "sha256-u+zaMoX64GcTKE7QIF5WyENTogLBMTCenoI8hPY7m08=";
   };
-  sourceRoot = "source/sdk/storage/azure-storage-blobs";
+  sourceRoot = "${finalAttrs.src.name}/sdk/storage/azure-storage-blobs";
 
   postPatch = ''
     sed -i '/CMAKE_CXX_STANDARD/d' CMakeLists.txt
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/storage-common.nix b/pkgs/development/libraries/azure-sdk-for-cpp/storage-common.nix
index 284e2ad12e65..74f74639bd37 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/storage-common.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/storage-common.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "azure-storage-common_12.11.0";
     hash = "sha256-u+zaMoX64GcTKE7QIF5WyENTogLBMTCenoI8hPY7m08=";
   };
-  sourceRoot = "source/sdk/storage/azure-storage-common";
+  sourceRoot = "${finalAttrs.src.name}/sdk/storage/azure-storage-common";
 
   postPatch = ''
     sed -i '/CMAKE_CXX_STANDARD/d' CMakeLists.txt
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/storage-files-datalake.nix b/pkgs/development/libraries/azure-sdk-for-cpp/storage-files-datalake.nix
index 310154dd8b2b..a543e40332ef 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/storage-files-datalake.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/storage-files-datalake.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "azure-storage-files-datalake_12.13.0";
     hash = "sha256-u+zaMoX64GcTKE7QIF5WyENTogLBMTCenoI8hPY7m08=";
   };
-  sourceRoot = "source/sdk/storage/azure-storage-files-datalake";
+  sourceRoot = "${finalAttrs.src.name}/sdk/storage/azure-storage-files-datalake";
 
   postPatch = ''
     sed -i '/CMAKE_CXX_STANDARD/d' CMakeLists.txt
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/storage-files-shares.nix b/pkgs/development/libraries/azure-sdk-for-cpp/storage-files-shares.nix
index 141392b262e7..79b6dab56a76 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/storage-files-shares.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/storage-files-shares.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "azure-storage-files-shares_12.15.0";
     hash = "sha256-u+zaMoX64GcTKE7QIF5WyENTogLBMTCenoI8hPY7m08=";
   };
-  sourceRoot = "source/sdk/storage/azure-storage-files-shares";
+  sourceRoot = "${finalAttrs.src.name}/sdk/storage/azure-storage-files-shares";
 
   postPatch = ''
     sed -i '/CMAKE_CXX_STANDARD/d' CMakeLists.txt
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/storage-queues.nix b/pkgs/development/libraries/azure-sdk-for-cpp/storage-queues.nix
index 481aefb3459f..ef8cf9188416 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/storage-queues.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/storage-queues.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "azure-storage-queues_12.5.0";
     hash = "sha256-u+zaMoX64GcTKE7QIF5WyENTogLBMTCenoI8hPY7m08=";
   };
-  sourceRoot = "source/sdk/storage/azure-storage-queues";
+  sourceRoot = "${finalAttrs.src.name}/sdk/storage/azure-storage-queues";
 
   postPatch = ''
     sed -i '/CMAKE_CXX_STANDARD/d' CMakeLists.txt
