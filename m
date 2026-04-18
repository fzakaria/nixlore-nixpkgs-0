From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yersinia: fix build with gcc15
Date: Sat, 18 Apr 2026 16:22:23 +0000
Message-ID: <511182.patch.81b61ada960b@nixpkgs.nixlore.dev>
In-Reply-To: <511182@nixpkgs.nixlore.dev>
References: <511182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511182/commits/81b61ada960b8fe244c8ec8219b418a5626b108c
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ye/yersinia/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ye/yersinia/package.nix b/pkgs/by-name/ye/yersinia/package.nix
index e1b59886363f..8de177b26463 100644
--- a/pkgs/by-name/ye/yersinia/package.nix
+++ b/pkgs/by-name/ye/yersinia/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchDebianPatch,
   autoreconfHook,
   pkg-config,
   ncurses,
@@ -25,6 +26,16 @@ stdenv.mkDerivation {
     sha256 = "sha256-VShg9Nzd8dzUNiqYnKcDzRgqjwar/8XRGEJCJL25aR0=";
   };
 
+  patches = [
+    (fetchDebianPatch {
+      pname = "yersinia";
+      version = "0.8.2";
+      debianRevision = "2.3";
+      patch = "fix-ftbfs.patch";
+      hash = "sha256-qoD627fcIGmlWT2Uz+85tgIf7KtD11gtUu1N+Ol4T/A=";
+    })
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
