From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains-jdk: generate cacerts from cacert
Date: Fri, 23 Oct 2026 11:20:19 +0000
Message-ID: <577767.patch.34f61387b674@nixpkgs.nixlore.dev>
In-Reply-To: <577767@nixpkgs.nixlore.dev>
References: <577767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577767/commits/34f61387b674b95f752688a9c49f5cc7065f3bc0
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/compilers/jetbrains-jdk/common.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/compilers/jetbrains-jdk/common.nix b/pkgs/development/compilers/jetbrains-jdk/common.nix
index c9467895fafd..f9453196934a 100644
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
@@ -115,6 +117,14 @@ jdk.overrideAttrs (oldAttrs: {
 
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
 
