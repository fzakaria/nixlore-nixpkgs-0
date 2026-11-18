From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x265: fix loongarch64-linux build
Date: Wed, 18 Nov 2026 09:51:17 +0000
Message-ID: <589859.patch.2a50fda8ce35@nixpkgs.nixlore.dev>
In-Reply-To: <589859@nixpkgs.nixlore.dev>
References: <589859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589859/commits/2a50fda8ce3556abf852f101dd340ddad59ed198
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x2/x265/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/x2/x265/package.nix b/pkgs/by-name/x2/x265/package.nix
index 21a762797b3e..600f92ba1e9a 100644
--- a/pkgs/by-name/x2/x265/package.nix
+++ b/pkgs/by-name/x2/x265/package.nix
@@ -3,6 +3,7 @@
   gccStdenv,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   nasm,
 
@@ -53,6 +54,16 @@ stdenv.mkDerivation (finalAttrs: {
     # fix compilation with gcc15
     # https://bitbucket.org/multicoreware/x265_git/pull-requests/36
     ./gcc15-fixes.patch
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLoongArch64 [
+    # fix build on loongarch64-linux
+    # https://github.com/Multicorewareinc/x265/pull/941
+    (fetchpatch2 {
+      url = "https://github.com/Multicorewareinc/x265/commit/af35fda1b45bd575b713aef979eed9352e7be1ec.patch?full_index=1";
+      stripLen = 2;
+      extraPrefix = "";
+      hash = "sha256-9S/AXFCXx24GK3vK6prKfuSSqAS0DWDN+rCydU8ES2M=";
+    })
   ];
 
   sourceRoot = "${finalAttrs.src.name}/source";
