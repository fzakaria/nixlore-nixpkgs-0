From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] nixVersions.nix_2_3: Remove aws support
Date: Fri, 25 Jul 2025 18:04:42 +0000
Message-ID: <428410.patch.09a11ee4725f@nixpkgs.nixlore.dev>
In-Reply-To: <428410@nixpkgs.nixlore.dev>
References: <428410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428410/commits/09a11ee4725f0496e093a0c8735fd9a8e642621b
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nix/common-autoconf.nix                   |   4 +-
 pkgs/tools/package-management/nix/default.nix |   6 +-
 .../package-management/nix/dependencies.nix   |  66 ---------
 ...-cpp-TransferManager-ContentEncoding.patch | 127 ------------------
 4 files changed, 4 insertions(+), 199 deletions(-)
 delete mode 100644 pkgs/tools/package-management/nix/patches/aws-sdk-cpp-TransferManager-ContentEncoding.patch

diff --git a/pkgs/tools/package-management/nix/common-autoconf.nix b/pkgs/tools/package-management/nix/common-autoconf.nix
index 6f9b4fef5747..5f330ea6bee5 100644
--- a/pkgs/tools/package-management/nix/common-autoconf.nix
+++ b/pkgs/tools/package-management/nix/common-autoconf.nix
@@ -21,6 +21,7 @@
 }@args:
 assert (hash == null) -> (src != null);
 let
+  atLeast24 = lib.versionAtLeast version "2.4";
   atLeast224 = lib.versionAtLeast version "2.24pre";
   atLeast225 = lib.versionAtLeast version "2.25pre";
 in
@@ -75,7 +76,8 @@ in
   withAWS ?
     lib.meta.availableOn stdenv.hostPlatform aws-c-common
     && !enableStatic
-    && (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin),
+    && (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin)
+    && atLeast24,
   aws-c-common,
   aws-sdk-cpp,
   withLibseccomp ? lib.meta.availableOn stdenv.hostPlatform libseccomp,
diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 4af9ac7f772b..033c560aa01c 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -29,11 +29,7 @@ let
           stateDir
           confDir
           ;
-        aws-sdk-cpp =
-          if lib.versionAtLeast args.version "2.12pre" then
-            nixDependencies.aws-sdk-cpp
-          else
-            nixDependencies.aws-sdk-cpp-old;
+        inherit (nixDependencies) aws-sdk-cpp;
       };
 
   # Called for Nix == 2.28. Transitional until we always use
diff --git a/pkgs/tools/package-management/nix/dependencies.nix b/pkgs/tools/package-management/nix/dependencies.nix
index cf3312d74779..a00078939ab7 100644
--- a/pkgs/tools/package-management/nix/dependencies.nix
+++ b/pkgs/tools/package-management/nix/dependencies.nix
@@ -9,72 +9,6 @@ regular@{
 {
   scopeFunction = scope: {
     boehmgc = regular.boehmgc.override { enableLargeConfig = true; };
-
-    # old nix fails to build with newer aws-sdk-cpp and the patch doesn't apply
-    aws-sdk-cpp-old =
-      (regular.aws-sdk-cpp.override {
-        apis = [
-          "s3"
-          "transfer"
-        ];
-        customMemoryManagement = false;
-      }).overrideAttrs
-        (args: rec {
-          # intentionally overriding postPatch
-          version = "1.9.294";
-
-          src = fetchFromGitHub {
-            owner = "aws";
-            repo = "aws-sdk-cpp";
-            rev = version;
-            hash = "sha256-Z1eRKW+8nVD53GkNyYlZjCcT74MqFqqRMeMc33eIQ9g=";
-          };
-          postPatch = ''
-            # Avoid blanket -Werror to evade build failures on less
-            # tested compilers.
-            substituteInPlace cmake/compiler_settings.cmake \
-              --replace '"-Werror"' ' '
-
-            # Missing includes for GCC11
-            sed '5i#include <thread>' -i \
-              aws-cpp-sdk-cloudfront-integration-tests/CloudfrontOperationTest.cpp \
-              aws-cpp-sdk-cognitoidentity-integration-tests/IdentityPoolOperationTest.cpp \
-              aws-cpp-sdk-dynamodb-integration-tests/TableOperationTest.cpp \
-              aws-cpp-sdk-elasticfilesystem-integration-tests/ElasticFileSystemTest.cpp \
-              aws-cpp-sdk-lambda-integration-tests/FunctionTest.cpp \
-              aws-cpp-sdk-mediastore-data-integration-tests/MediaStoreDataTest.cpp \
-              aws-cpp-sdk-queues/source/sqs/SQSQueue.cpp \
-              aws-cpp-sdk-redshift-integration-tests/RedshiftClientTest.cpp \
-              aws-cpp-sdk-s3-crt-integration-tests/BucketAndObjectOperationTest.cpp \
-              aws-cpp-sdk-s3-integration-tests/BucketAndObjectOperationTest.cpp \
-              aws-cpp-sdk-s3control-integration-tests/S3ControlTest.cpp \
-              aws-cpp-sdk-sqs-integration-tests/QueueOperationTest.cpp \
-              aws-cpp-sdk-transfer-tests/TransferTests.cpp
-            # Flaky on Hydra
-            rm aws-cpp-sdk-core-tests/aws/auth/AWSCredentialsProviderTest.cpp
-            # Includes aws-c-auth private headers, so only works with submodule build
-            rm aws-cpp-sdk-core-tests/aws/auth/AWSAuthSignerTest.cpp
-            # TestRandomURLMultiThreaded fails
-            rm aws-cpp-sdk-core-tests/http/HttpClientTest.cpp
-          ''
-          + lib.optionalString aws-sdk-cpp.stdenv.hostPlatform.isi686 ''
-            # EPSILON is exceeded
-            rm aws-cpp-sdk-core-tests/aws/client/AdaptiveRetryStrategyTest.cpp
-          '';
-
-          patches = (args.patches or [ ]) ++ [ ./patches/aws-sdk-cpp-TransferManager-ContentEncoding.patch ];
-
-          # only a stripped down version is build which takes a lot less resources to build
-          requiredSystemFeatures = [ ];
-          meta = args.meta // {
-            description = "C++ interface for Amazon Web Services (Old version)";
-            # The aws packages got updated and are no longer compatible with this old version.
-            # If someone wants to fix it then start with the patch here
-            # https://github.com/NixOS/nixpkgs/pull/428410#issuecomment-3121681782
-            broken = true;
-          };
-        });
-
     aws-sdk-cpp =
       (regular.aws-sdk-cpp.override {
         apis = [
diff --git a/pkgs/tools/package-management/nix/patches/aws-sdk-cpp-TransferManager-ContentEncoding.patch b/pkgs/tools/package-management/nix/patches/aws-sdk-cpp-TransferManager-ContentEncoding.patch
deleted file mode 100644
index 59cc305a60bc..000000000000
--- a/pkgs/tools/package-management/nix/patches/aws-sdk-cpp-TransferManager-ContentEncoding.patch
+++ /dev/null
@@ -1,127 +0,0 @@
-From 7d58e303159b2fb343af9a1ec4512238efa147c7 Mon Sep 17 00:00:00 2001
-From: Eelco Dolstra <edolstra@gmail.com>
-Date: Mon, 6 Aug 2018 17:15:04 +0200
-Subject: [PATCH] TransferManager: Allow setting a content-encoding for S3 uploads
-
---- a/aws-cpp-sdk-transfer/include/aws/transfer/TransferHandle.h
-+++ b/aws-cpp-sdk-transfer/include/aws/transfer/TransferHandle.h
-@@ -297,6 +297,14 @@ namespace Aws
-              * Content type of the object being transferred
-              */
-             inline void SetContentType(const Aws::String& value) { std::lock_guard<std::mutex> locker(m_getterSetterLock); m_contentType = value; }
-+            /**
-+             * Content encoding of the object being transferred
-+             */
-+            inline const Aws::String GetContentEncoding() const { std::lock_guard<std::mutex> locker(m_getterSetterLock); return m_contentEncoding; }
-+            /**
-+             * Content type of the object being transferred
-+             */
-+            inline void SetContentEncoding(const Aws::String& value) { std::lock_guard<std::mutex> locker(m_getterSetterLock); m_contentEncoding = value; }
-             /**
-              * In case of an upload, this is the metadata that was placed on the object when it was uploaded.
-              * In the case of a download, this is the object metadata from the GetObject operation.
-@@ -383,6 +391,7 @@ namespace Aws
-             Aws::String m_key;
-             Aws::String m_fileName;
-             Aws::String m_contentType;
-+            Aws::String m_contentEncoding;
-             Aws::String m_versionId;
-             Aws::Map<Aws::String, Aws::String> m_metadata;
-             TransferStatus m_status;
---- a/aws-cpp-sdk-transfer/include/aws/transfer/TransferManager.h
-+++ b/aws-cpp-sdk-transfer/include/aws/transfer/TransferManager.h
-@@ -154,7 +154,8 @@ namespace Aws
-                                                        const Aws::String& keyName,
-                                                        const Aws::String& contentType, 
-                                                        const Aws::Map<Aws::String, Aws::String>& metadata,
--                                                       const std::shared_ptr<const Aws::Client::AsyncCallerContext>& context = nullptr);
-+                                                       const std::shared_ptr<const Aws::Client::AsyncCallerContext>& context = nullptr,
-+                                                       const Aws::String& contentEncoding = "");
- 
-             /**
-              * Downloads the contents of bucketName/keyName in S3 to the file specified by writeToFile. This will perform a GetObject operation.
-@@ -246,7 +247,8 @@ namespace Aws
-                                                                    const Aws::Map<Aws::String,
-                                                                    Aws::String>& metadata,
-                                                                    const std::shared_ptr<const Aws::Client::AsyncCallerContext>& context,
--                                                                   const Aws::String& fileName = "");
-+                                                                   const Aws::String& fileName = "",
-+                                                                   const Aws::String& contentEncoding = "");
- 
-             /**
-              * Submits the actual task to task schecduler
-@@ -262,7 +264,8 @@ namespace Aws
-                                                          const Aws::String& keyName,
-                                                          const Aws::String& contentType,
-                                                          const Aws::Map<Aws::String, Aws::String>& metadata,
--                                                         const std::shared_ptr<const Aws::Client::AsyncCallerContext>& context);
-+                                                         const std::shared_ptr<const Aws::Client::AsyncCallerContext>& context,
-+                                                         const Aws::String& contentEncoding);
- 
-             /**
-              * Uploads the contents of file, to bucketName/keyName in S3. contentType and metadata will be added to the object. If the object is larger than the configured bufferSize,
---- a/aws-cpp-sdk-transfer/source/transfer/TransferManager.cpp
-+++ b/aws-cpp-sdk-transfer/source/transfer/TransferManager.cpp
-@@ -87,9 +87,10 @@ namespace Aws
-                                                                     const Aws::String& bucketName,
-                                                                     const Aws::String& keyName, const Aws::String& contentType,
-                                                                     const Aws::Map<Aws::String, Aws::String>& metadata,
--                                                                    const std::shared_ptr<const Aws::Client::AsyncCallerContext>& context)
-+                                                                    const std::shared_ptr<const Aws::Client::AsyncCallerContext>& context,
-+                                                                    const Aws::String& contentEncoding)
-         {
--            return this->DoUploadFile(fileStream, bucketName, keyName, contentType, metadata, context);
-+            return this->DoUploadFile(fileStream, bucketName, keyName, contentType, metadata, context, contentEncoding);
-         }
- 
-         std::shared_ptr<TransferHandle> TransferManager::DownloadFile(const Aws::String& bucketName,
-@@ -286,6 +287,9 @@ namespace Aws
-                 createMultipartRequest.WithKey(handle->GetKey());
-                 createMultipartRequest.WithMetadata(handle->GetMetadata());
- 
-+                if (handle->GetContentEncoding() != "")
-+                    createMultipartRequest.WithContentEncoding(handle->GetContentEncoding());
-+
-                 auto createMultipartResponse = m_transferConfig.s3Client->CreateMultipartUpload(createMultipartRequest);
-                 if (createMultipartResponse.IsSuccess())
-                 {
-@@ -441,6 +445,9 @@ namespace Aws
- 
-             putObjectRequest.SetContentType(handle->GetContentType());
- 
-+            if (handle->GetContentEncoding() != "")
-+                putObjectRequest.SetContentEncoding(handle->GetContentEncoding());
-+
-             auto buffer = m_bufferManager.Acquire();
- 
-             auto lengthToWrite = (std::min)(m_transferConfig.bufferSize, handle->GetBytesTotalSize());
-@@ -1140,12 +1147,15 @@ namespace Aws
-                                                                                 const Aws::String& contentType,
-                                                                                 const Aws::Map<Aws::String, Aws::String>& metadata,
-                                                                                 const std::shared_ptr<const Aws::Client::AsyncCallerContext>& context,
--                                                                                const Aws::String& fileName)
-+                                                                                const Aws::String& fileName,
-+                                                                                const Aws::String& contentEncoding)
-         {
-             auto handle = Aws::MakeShared<TransferHandle>(CLASS_TAG, bucketName, keyName, 0, fileName);
-             handle->SetContentType(contentType);
-             handle->SetMetadata(metadata);
-             handle->SetContext(context);
-+            if (contentEncoding != "")
-+                handle->SetContentEncoding(contentEncoding);
- 
-             if (!fileStream->good())
-             {
-@@ -1213,9 +1223,10 @@ namespace Aws
-                                                                       const Aws::String& keyName,
-                                                                       const Aws::String& contentType,
-                                                                       const Aws::Map<Aws::String, Aws::String>& metadata,
--                                                                      const std::shared_ptr<const Aws::Client::AsyncCallerContext>& context)
-+                                                                      const std::shared_ptr<const Aws::Client::AsyncCallerContext>& context,
-+                                                                      const Aws::String& contentEncoding)
-         {
--            auto handle = CreateUploadFileHandle(fileStream.get(), bucketName, keyName, contentType, metadata, context);
-+            auto handle = CreateUploadFileHandle(fileStream.get(), bucketName, keyName, contentType, metadata, context, "", contentEncoding);
-             return SubmitUpload(handle, fileStream);
-         }
- 
