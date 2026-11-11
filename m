From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] jetbrains-jdk: generate cacerts from cacert
Date: Wed, 11 Nov 2026 09:15:19 +0000
Message-ID: <586630.patch.39a2fbf23347@nixpkgs.nixlore.dev>
In-Reply-To: <586630@nixpkgs.nixlore.dev>
References: <586630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586630/commits/39a2fbf23347c19cb36293099784629daf4937ae
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 34f61387b674b95f752688a9c49f5cc7065f3bc0)
---
 pkgs/development/compilers/jetbrains-jdk/common.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/compilers/jetbrains-jdk/common.nix b/pkgs/development/compilers/jetbrains-jdk/common.nix
index 4a685776d46a..95d5908fd212 100644
--- a/pkgs/development/compilers/jetbrains-jdk/common.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/common.nix
@@ -3,6 +3,8 @@
   stdenv,
   fetchFromGitHub,
   jdk,
+  cacert,
+  jre-generate-cacerts,
   git,
   autoconf,
   unzip,
@@ -116,6 +118,14 @@ jdk.overrideAttrs (oldAttrs: {
 
     ${lib.concatMapStringsSep "\n" (flag: ''realConfigureFlags+=("${flag}")'') extraConfigureFlags}
 
+    # dontConfigure skips openjdk's preConfigure, so generate cacerts from cacert here
+    mkdir "$NIX_BUILD_TOP/cacerts-gen"
+    pushd "$NIX_BUILD_TOP/cacerts-gen"
+    JAVA_TOOL_OPTIONS="-Dkeystore.pkcs12.certProtectionAlgorithm=NONE -Dkeystore.pkcs12.macAlgorithm=NONE" \
+      ${jre-generate-cacerts} ${jdk.home}/bin/keytool ${cacert}/etc/ssl/certs/ca-bundle.crt
+    popd
+    realConfigureFlags+=("--with-cacerts-file=$NIX_BUILD_TOP/cacerts-gen/cacerts")
+
     echo "computed configure flags: ''${realConfigureFlags[*]}"
     substituteInPlace jb/project/tools/linux/scripts/mkimages_${arch}.sh --replace-fail "STATIC_CONF_ARGS" "STATIC_CONF_ARGS ''${realConfigureFlags[*]}"
 
