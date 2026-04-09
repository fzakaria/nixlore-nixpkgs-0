From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: set the module cache directory
Date: Thu, 09 Apr 2026 12:15:27 +0000
Message-ID: <508307.patch.43d3e55a8714@nixpkgs.nixlore.dev>
In-Reply-To: <508307@nixpkgs.nixlore.dev>
References: <508307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508307/commits/43d3e55a87144b1cf0ca0498b493907e97f8ea36
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/cc-wrapper.sh | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index 246c1b1f65f6..191f6e651d10 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -181,6 +181,14 @@ if [[ "$isCxx" = 1 ]]; then
     if [[ "$cxxLibrary" = 1 ]]; then
         NIX_CFLAGS_LINK_@suffixSalt@+=" $NIX_CXXSTDLIB_LINK_@suffixSalt@"
     fi
+    # Give clang a stable, build-local module cache directory. Clang creates
+    # the directory itself if it does not exist yet.
+    # We're not using a flag for this, because it causes warnings when it's
+    # unused. We need to set it explicitly, because otherwise it points to a
+    # directory under HOME and fails inside a sandbox.
+    if [[ "@isClang@" = 1 ]]; then
+        export CLANG_MODULE_CACHE_PATH="$NIX_BUILD_TOP/clang-modules-cache"
+    fi
 fi
 
 source @out@/nix-support/add-hardening.sh
