From: "Wong Ding Feng" <dingfengwong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aeron-cpp: 1.50.2 -> 1.54.0
Date: Sat, 21 Mar 2026 13:47:13 +0000
Message-ID: <501950.patch.32672fe3d120@nixpkgs.nixlore.dev>
In-Reply-To: <501950@nixpkgs.nixlore.dev>
References: <501950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501950/commits/32672fe3d12056ea09e1cccd34c0f3a02874c856
X-GitHub-Login: TomatoCream
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aeron-cpp/aeron-all.patch     |  22 ++-
 .../ae/aeron-cpp/aeron-archive-sbe.patch      | 151 +++++++++++++++++-
 pkgs/by-name/ae/aeron-cpp/package.nix         |  22 +--
 3 files changed, 172 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/ae/aeron-cpp/aeron-all.patch b/pkgs/by-name/ae/aeron-cpp/aeron-all.patch
index 40dd24c14b0c..670d3cc87a61 100644
--- a/pkgs/by-name/ae/aeron-cpp/aeron-all.patch
+++ b/pkgs/by-name/ae/aeron-cpp/aeron-all.patch
@@ -1,11 +1,25 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 2e08581..ee0e1c1 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -323,7 +323,7 @@ if (BUILD_AERON_ARCHIVE_API)
+@@ -377,19 +377,7 @@ if (BUILD_AERON_ARCHIVE_API)
          "${CMAKE_CURRENT_SOURCE_DIR}}/aeron-archive/src/main/java/*.java")
  
      add_custom_command(OUTPUT ${AERON_ALL_JAR}
--        COMMAND ${CMAKE_COMMAND} -E env JAVA_HOME=$ENV{JAVA_HOME} BUILD_JAVA_HOME=$ENV{BUILD_JAVA_HOME} BUILD_JAVA_VERSION=$ENV{BUILD_JAVA_VERSION} ${GRADLE_WRAPPER} :aeron-all:clean :aeron-all:assemble --no-daemon -x javadoc --console=plain -q
-+        COMMAND ln --symbolic  ${CMAKE_CURRENT_SOURCE_DIR}/aeron-all.jar ${AERON_ALL_JAR}
+-        COMMAND ${CMAKE_COMMAND}
+-                -E env
+-                JAVA_HOME=${JAVA_HOME}
+-                BUILD_JAVA_HOME=${BUILD_JAVA_HOME}
+-                BUILD_JAVA_VERSION=${BUILD_JAVA_VERSION}
+-                ${GRADLE_WRAPPER}
+-                :aeron-all:clean
+-                :aeron-all:assemble
+-                --exclude-task  javadoc
+-                --exclude-task  check
+-                --no-daemon
+-                --console=plain
+-                --quiet
++        COMMAND ln --symbolic ${CMAKE_CURRENT_SOURCE_DIR}/aeron-all.jar ${AERON_ALL_JAR}
          DEPENDS ${AERON_ALL_SOURCES}
          WORKING_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}
-         COMMENT "Generating aeron-all jar")
+         COMMENT "Generating aeron-all jar"
diff --git a/pkgs/by-name/ae/aeron-cpp/aeron-archive-sbe.patch b/pkgs/by-name/ae/aeron-cpp/aeron-archive-sbe.patch
index d4a845f2bf7b..2d1a005d7c1d 100644
--- a/pkgs/by-name/ae/aeron-cpp/aeron-archive-sbe.patch
+++ b/pkgs/by-name/ae/aeron-cpp/aeron-archive-sbe.patch
@@ -1,11 +1,146 @@
---- a/aeron-archive/src/main/cpp/CMakeLists.txt
-+++ b/aeron-archive/src/main/cpp/CMakeLists.txt
-@@ -59,7 +59,7 @@ set(GENERATED_CODECS
-     ${ARCHIVE_CODEC_TARGET_DIR}/aeron_archive_client/RecordingSignalEvent.h)
+diff --git a/aeron-archive/src/main/c/CMakeLists.txt b/aeron-archive/src/main/c/CMakeLists.txt
+index ad9d9f9..aa6bd11 100644
+--- a/aeron-archive/src/main/c/CMakeLists.txt
++++ b/aeron-archive/src/main/c/CMakeLists.txt
+@@ -65,62 +65,62 @@ endif ()
  
- add_custom_command(OUTPUT ${GENERATED_CODECS}
--    COMMAND ${CMAKE_COMMAND} -E env JAVA_HOME=$ENV{JAVA_HOME} BUILD_JAVA_HOME=$ENV{BUILD_JAVA_HOME} BUILD_JAVA_VERSION=$ENV{BUILD_JAVA_VERSION} ${GRADLE_WRAPPER} -Dcodec.target.dir=${ARCHIVE_CODEC_TARGET_DIR} :aeron-archive:generateCppCodecs --no-daemon --console=plain -q
-+    COMMAND ${CMAKE_COMMAND} -E env JAVA_HOME=$ENV{JAVA_HOME} BUILD_JAVA_HOME=$ENV{BUILD_JAVA_HOME} BUILD_JAVA_VERSION=$ENV{BUILD_JAVA_VERSION} java -cp sbe.jar -Dsbe.output.dir=${ARCHIVE_CODEC_TARGET_DIR} -Dsbe.target.language=Cpp -Dsbe.target.namespace=aeron.archive.client uk.co.real_logic.sbe.SbeTool ${ARCHIVE_CODEC_SCHEMA_DIR}/aeron-archive-codecs.xml
+ set(CODEC_SCHEMA ${ARCHIVE_CODEC_SCHEMA_DIR}/aeron-archive-codecs.xml)
+ set(GENERATED_C_CODECS
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/archiveIdRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/attachSegmentsRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/authConnectRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/booleanType.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/boundedReplayRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/catalogHeader.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/challenge.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/challengeResponse.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/closeSessionRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/connectRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/controlResponse.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/controlResponseCode.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/deleteDetachedSegmentsRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/detachSegmentsRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/extendRecordingRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/extendRecordingRequest2.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/findLastMatchingRecordingRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/keepAliveRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/listRecordingRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/listRecordingSubscriptionsRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/listRecordingsForUriRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/listRecordingsRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/maxRecordedPositionRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/messageHeader.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/migrateSegmentsRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/purgeRecordingRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/purgeSegmentsRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/recordingDescriptor.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/recordingDescriptorHeader.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/recordingPositionRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/recordingProgress.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/recordingSignal.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/recordingSignalEvent.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/recordingStarted.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/recordingState.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/recordingStopped.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/recordingSubscriptionDescriptor.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/replayRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/replayTokenRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/replicateRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/replicateRequest2.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/sourceLocation.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/startPositionRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/startRecordingRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/startRecordingRequest2.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/stopAllReplaysRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/stopPositionRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/stopRecordingByIdentityRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/stopRecordingRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/stopRecordingSubscriptionRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/stopReplayRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/stopReplicationRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/taggedReplicateRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/truncateRecordingRequest.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/varAsciiEncoding.h
+-    ${ARCHIVE_CODEC_TARGET_DIR}/aeron_c_archive_client/varDataEncoding.h)
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/archiveIdRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/attachSegmentsRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/authConnectRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/booleanType.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/boundedReplayRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/catalogHeader.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/challenge.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/challengeResponse.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/closeSessionRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/connectRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/controlResponse.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/controlResponseCode.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/deleteDetachedSegmentsRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/detachSegmentsRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/extendRecordingRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/extendRecordingRequest2.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/findLastMatchingRecordingRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/keepAliveRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/listRecordingRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/listRecordingSubscriptionsRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/listRecordingsForUriRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/listRecordingsRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/maxRecordedPositionRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/messageHeader.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/migrateSegmentsRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/purgeRecordingRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/purgeSegmentsRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/recordingDescriptor.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/recordingDescriptorHeader.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/recordingPositionRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/recordingProgress.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/recordingSignal.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/recordingSignalEvent.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/recordingStarted.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/recordingState.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/recordingStopped.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/recordingSubscriptionDescriptor.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/replayRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/replayTokenRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/replicateRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/replicateRequest2.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/sourceLocation.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/startPositionRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/startRecordingRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/startRecordingRequest2.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/stopAllReplaysRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/stopPositionRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/stopRecordingByIdentityRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/stopRecordingRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/stopRecordingSubscriptionRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/stopReplayRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/stopReplicationRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/taggedReplicateRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/truncateRecordingRequest.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/varAsciiEncoding.h
++    ${ARCHIVE_CODEC_TARGET_DIR}/c/aeron_archive_client/varDataEncoding.h)
+ 
+ add_custom_command(OUTPUT ${GENERATED_C_CODECS}
+     COMMAND ${CMAKE_COMMAND}
+@@ -128,12 +128,16 @@ add_custom_command(OUTPUT ${GENERATED_C_CODECS}
+             JAVA_HOME=${JAVA_HOME}
+             BUILD_JAVA_HOME=${BUILD_JAVA_HOME}
+             BUILD_JAVA_VERSION=${BUILD_JAVA_VERSION}
+-            ${GRADLE_WRAPPER}
+-            -Dcodec.target.dir=${ARCHIVE_C_CODEC_TARGET_DIR}
+-            :aeron-archive:generateCCodecs
+-            --no-daemon
+-            --console=plain
+-            --quiet
++            java
++            --add-opens
++            java.base/jdk.internal.misc=ALL-UNNAMED
++            -cp
++            sbe.jar
++            -Dsbe.output.dir=${ARCHIVE_C_CODEC_TARGET_DIR}
++            -Dsbe.target.language=C
++            -Dsbe.target.namespace=aeron.archive.client
++            uk.co.real_logic.sbe.SbeTool
++            ${CODEC_SCHEMA}
      DEPENDS ${CODEC_SCHEMA} aeron-all-jar
      WORKING_DIRECTORY ${ARCHIVE_CODEC_WORKING_DIR}
-     COMMENT "Generating C++ Archive codecs")
+     COMMENT "Generating C Archive codecs"
diff --git a/pkgs/by-name/ae/aeron-cpp/package.nix b/pkgs/by-name/ae/aeron-cpp/package.nix
index 9ba047aae9f3..7abf3f5c4b0a 100644
--- a/pkgs/by-name/ae/aeron-cpp/package.nix
+++ b/pkgs/by-name/ae/aeron-cpp/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   fetchMavenArtifact,
   fixDarwinDylibNames,
-  jdk11,
+  jdk17,
   lib,
   libbsd,
   libuuid,
@@ -18,14 +18,14 @@
 let
   version = aeron.version;
 
-  sbeAll_1_31_1 = fetchMavenArtifact {
+  sbeAll_1_41_0 = fetchMavenArtifact {
     groupId = "uk.co.real-logic";
-    version = "1.31.1";
+    version = "1.41.0";
     artifactId = "sbe-all";
-    hash = "sha512-Ypsk8PbShFOxm49u1L+TTuApaW6ECTSee+hHEhmY/jNi5AymHXBWwDMBMkzC25aowiHLJS5EnzLk6hu9Lea93Q==";
+    hash = "sha256-cptCcb61d/OAOAoXk+YPFW/3WFmwjqYDxOKua16aBMo=";
   };
 
-  sbeAll = sbeAll_1_31_1;
+  sbeAll = sbeAll_1_41_0;
 
 in
 
@@ -37,7 +37,7 @@ stdenv.mkDerivation {
     owner = "aeron-io";
     repo = "aeron";
     tag = version;
-    hash = "sha256-sROEZVOfScrlqMLbfrPtw3LQCQ5TfMcrLiP6j/Z9rSM=";
+    hash = "sha256-TkA/h2vHCUlg2M9u9mnoEGfzR/LNQ8TDiMDNaKw8YXM=";
   };
 
   patches = [
@@ -45,7 +45,7 @@ stdenv.mkDerivation {
     # Use pre-built aeron-all.jar from Maven repo, avoiding Gradle
 
     ./aeron-archive-sbe.patch
-    # Use SBE tool to generate C++ codecs, avoiding Gradle
+    # Use SBE tool to generate C codecs, avoiding Gradle
   ];
 
   buildInputs = [
@@ -56,7 +56,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     cmake
-    jdk11
+    jdk17
     makeWrapper
     patchelf
   ]
@@ -97,10 +97,10 @@ stdenv.mkDerivation {
 
       make -j $NIX_BUILD_CORES \
         aeron \
-        aeron_archive_client \
-        aeron_client_shared \
+        aeron_static \
+        aeron_archive_c_client \
+        aeron_archive_c_client_static \
         aeron_driver \
-        aeron_client \
         aeron_driver_static \
         aeronmd
 
