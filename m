From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] filebench: fix for gcc 15
Date: Wed, 06 May 2026 05:18:51 +0000
Message-ID: <517140.patch.b0bd0cdf9a58@nixpkgs.nixlore.dev>
In-Reply-To: <517140@nixpkgs.nixlore.dev>
References: <517140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517140/commits/b0bd0cdf9a5872bd1dd47c0ea401b5574b8f058d
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filebench/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/fi/filebench/package.nix b/pkgs/by-name/fi/filebench/package.nix
index 1fd8500f7f2c..aaeb6cc49f4b 100644
--- a/pkgs/by-name/fi/filebench/package.nix
+++ b/pkgs/by-name/fi/filebench/package.nix
@@ -2,6 +2,8 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
+
   autoreconfHook,
   bison,
   flex,
@@ -18,6 +20,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-IVQSEUZOC+X3C994tnk0n3NI7yu2yPAWlPA7zdSbvlg=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "gcc-15.patch";
+      url = "https://github.com/filebench/filebench/commit/82191902e44b7a136adb9285bcce3d4a52551b9e.patch?full_index=1";
+      hash = "sha256-Uf4DrHZl94m502C7MynMtYpon1886RLbXGKW6lYq1SI=";
+    })
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     bison
