From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_26: fix build with simdutf without atomic
Date: Tue, 22 Sep 2026 20:47:40 +0000
Message-ID: <566000.patch.1ba6944df413@nixpkgs.nixlore.dev>
In-Reply-To: <566000@nixpkgs.nixlore.dev>
References: <566000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566000/commits/1ba6944df413b50ef0ff0c26942383f0ce0aae52
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: unstable has atomic support
---
 pkgs/development/web/nodejs/v26.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/development/web/nodejs/v26.nix b/pkgs/development/web/nodejs/v26.nix
index 7035607ca7fc..d320455d4d3b 100644
--- a/pkgs/development/web/nodejs/v26.nix
+++ b/pkgs/development/web/nodejs/v26.nix
@@ -49,6 +49,24 @@ buildNodejs {
       ./use-nix-codesign.patch
 
       ./fix-temporal-integration-with-shared-icu.patch
+
+      # Upstream started requiring shared simdutf built with atomic support. Reverting that on 26.05.
+      (fetchpatch2 {
+        url = "https://github.com/nodejs/node/commit/7e3d61c416407bb5259f63a007df16bcc3c715ef.patch?full_index=1";
+        hash = "sha256-uxAPKrYXrgfF42Kh73suHc71drfkJvypHbKTdUktKnM=";
+        includes = [ "deps/v8/src/*" ];
+        revert = true;
+      })
+      (fetchpatch2 {
+        url = "https://github.com/nodejs/node/commit/f3ae4554feb2d043cdc3d24898f6173add1fcac8.patch?full_index=1";
+        hash = "sha256-+P+6pMBcG2Utcg2aPQTDdYOy/9bdkX7X/gttXNghDYM=";
+        excludes = [
+          ".github/workflows/test-shared.yml"
+          "tools/nix/*"
+          "shell.nix"
+        ];
+        revert = true;
+      })
     ]
     ++ gypPatches;
 }
