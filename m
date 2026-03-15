From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cc-wrapper: add NIX_CFLAGS_LINK_BEFORE
Date: Sun, 15 Mar 2026 18:32:20 +0000
Message-ID: <500172.patch.efd484008151@nixpkgs.nixlore.dev>
In-Reply-To: <500172@nixpkgs.nixlore.dev>
References: <500172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500172/commits/efd4840081517208a31faf4c75846398fd0dfebe
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar to existing NIX_CFLAGS_COMPILE_BEFORE, needed for stdenv pkgsStatic adapter
to work for -static-pie which must be at the front to allow -shared to override.
---
 pkgs/build-support/cc-wrapper/add-flags.sh  | 1 +
 pkgs/build-support/cc-wrapper/cc-wrapper.sh | 3 ++-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/add-flags.sh b/pkgs/build-support/cc-wrapper/add-flags.sh
index a86f65d03f97..7a1306e36f20 100644
--- a/pkgs/build-support/cc-wrapper/add-flags.sh
+++ b/pkgs/build-support/cc-wrapper/add-flags.sh
@@ -8,6 +8,7 @@ var_templates_list=(
     NIX_CFLAGS_COMPILE
     NIX_CFLAGS_COMPILE_BEFORE
     NIX_CFLAGS_LINK
+    NIX_CFLAGS_LINK_BEFORE
     NIX_CXXSTDLIB_COMPILE
     NIX_CXXSTDLIB_LINK
     NIX_GNATFLAGS_COMPILE
diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index 246c1b1f65f6..a0f1645976e8 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -190,10 +190,11 @@ extraAfter=(${hardeningCFlagsAfter[@]+"${hardeningCFlagsAfter[@]}"} $NIX_CFLAGS_
 extraBefore=(${hardeningCFlagsBefore[@]+"${hardeningCFlagsBefore[@]}"} $NIX_CFLAGS_COMPILE_BEFORE_@suffixSalt@)
 
 if [ "$dontLink" != 1 ]; then
-    linkType=$(checkLinkType $NIX_LDFLAGS_BEFORE_@suffixSalt@ "${params[@]}" ${NIX_CFLAGS_LINK_@suffixSalt@:-} $NIX_LDFLAGS_@suffixSalt@)
+    linkType=$(checkLinkType $NIX_CFLAGS_LINK_BEFORE_@suffixSalt@ $NIX_LDFLAGS_BEFORE_@suffixSalt@ "${params[@]}" ${NIX_CFLAGS_LINK_@suffixSalt@:-} $NIX_LDFLAGS_@suffixSalt@)
 
     # Add the flags that should only be passed to the compiler when
     # linking.
+    extraBefore+=($(filterRpathFlags "$linkType" $NIX_CFLAGS_LINK_BEFORE_@suffixSalt@))
     extraAfter+=($(filterRpathFlags "$linkType" $NIX_CFLAGS_LINK_@suffixSalt@))
 
     # Add the flags that should be passed to the linker (and prevent
