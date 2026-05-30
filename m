From: "Vinicius Deolindo" <git@vini.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] folly: fix ASAN detection
Date: Sat, 30 May 2026 03:23:49 +0000
Message-ID: <525824.patch.4273e28f4fc3@nixpkgs.nixlore.dev>
In-Reply-To: <525824@nixpkgs.nixlore.dev>
References: <525824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525824/commits/4273e28f4fc3c97d66ddd849d0ac4207089dbd52
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-5.5 (Medium)

Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
(cherry picked from commit 08423771b0ffd39d3776891f2a63a40d642aa426)
---
 pkgs/by-name/fo/folly/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index 9a956c41eeb0..196179c9e423 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -3,6 +3,7 @@
   stdenv,
 
   fetchFromGitHub,
+  fetchpatch2,
 
   cmake,
   ninja,
@@ -142,6 +143,14 @@ stdenv.mkDerivation (finalAttrs: {
 
     # https://github.com/facebook/folly/pull/2561
     ./memset-memcpy-aarch64.patch
+
+    # Use feature detection directly instead of private standard library
+    # macros to detect the presence of ASAN and otherwise fallback to
+    # _not_ having ASAN.
+    (fetchpatch2 {
+      url = "https://github.com/facebook/folly/commit/fdde9bc360d525a1b2889b9ba89d671c3a13e72e.patch?full_index=1";
+      hash = "sha256-+1XJRAl4o9YubjqdIgQZpyrMmcb2imBfQUmiHNmFMRE=";
+    })
   ];
 
   # https://github.com/NixOS/nixpkgs/issues/144170
