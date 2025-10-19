From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensoldat: fix build with cmake4
Date: Sun, 19 Oct 2025 01:13:50 +0000
Message-ID: <453388.patch.9d8d8f5ca2b5@nixpkgs.nixlore.dev>
In-Reply-To: <453388@nixpkgs.nixlore.dev>
References: <453388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453388/commits/9d8d8f5ca2b5ec4f29b698630913580433757fc2
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensoldat/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/op/opensoldat/package.nix b/pkgs/by-name/op/opensoldat/package.nix
index 76f713be4c9e..91e5513dda98 100644
--- a/pkgs/by-name/op/opensoldat/package.nix
+++ b/pkgs/by-name/op/opensoldat/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   fpc,
   zip,
   makeWrapper,
@@ -61,6 +62,13 @@ stdenv.mkDerivation rec {
     sha256 = "0kyxzikd4ngx3nshjw0411x61zqq1b7l01lxw41rlcy4nad3r0vi";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/opensoldat/opensoldat/commit/6d619849af70ad8b35dad6d51e656ac45165d4c3.patch?full_index=1";
+      hash = "sha256-0WKWLuhoN4vo6gysvARzZooofQ+UIRKh7fG7/PoCB+E=";
+    })
+  ];
+
   nativeBuildInputs = [
     fpc
     makeWrapper
