From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lely-core: fix build with gcc15
Date: Fri, 17 Apr 2026 07:17:53 +0000
Message-ID: <510807.patch.14d96abb46f2@nixpkgs.nixlore.dev>
In-Reply-To: <510807@nixpkgs.nixlore.dev>
References: <510807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510807/commits/14d96abb46f28c1ff91fd33b21438f358d9242d6
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lely-core/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/le/lely-core/package.nix b/pkgs/by-name/le/lely-core/package.nix
index 5f2aa132a9dd..c972c9bdd9ef 100644
--- a/pkgs/by-name/le/lely-core/package.nix
+++ b/pkgs/by-name/le/lely-core/package.nix
@@ -1,6 +1,7 @@
 {
   autoreconfHook,
   fetchFromGitLab,
+  fetchpatch,
   lib,
   stdenv,
 }:
@@ -20,6 +21,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-PuNE/lKsNNd4KDEcSsaz+IfP2hgT5M5VgLY1kVy1KCc=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://gitlab.com/lely_industries/lely-core/-/commit/6ed995fa86d828957b636a11470f150830d877ec.patch";
+      hash = "sha256-Q4Sza0hs0EE4EZ0nbYAs+/qO2uWKGveZ0+Tgx8xvmEs=";
+    })
+  ];
+
   outputs = [
     "out"
     "dev"
