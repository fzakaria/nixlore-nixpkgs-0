From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntttcp: fix build with gcc15
Date: Sun, 03 May 2026 22:28:06 +0000
Message-ID: <516263.patch.ac5aba834046@nixpkgs.nixlore.dev>
In-Reply-To: <516263@nixpkgs.nixlore.dev>
References: <516263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516263/commits/ac5aba8340465725923d38c883f20155e5935dec
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntttcp/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/nt/ntttcp/package.nix b/pkgs/by-name/nt/ntttcp/package.nix
index b70b308b26b2..1eb94fec9dca 100644
--- a/pkgs/by-name/nt/ntttcp/package.nix
+++ b/pkgs/by-name/nt/ntttcp/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -15,6 +16,13 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-6O7qSrR6EFr7k9lHQHGs/scZxJJ5DBNDxlSL5hzlRf4=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/microsoft/ntttcp-for-linux/commit/e18597c05e3d4b439849ce0e149cb701ff5a36c2.patch";
+      hash = "sha256-FOgjKseMDL1O1f+lgmmreGus4YRTZMwIJinh/7MT2Xk=";
+    })
+  ];
+
   preBuild = "cd src";
 
   installPhase = ''
