From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] findup: 1.1.3 -> 2.0.0
Date: Tue, 07 Oct 2025 05:43:33 +0000
Message-ID: <449363.patch.0a385bc3ab93@nixpkgs.nixlore.dev>
In-Reply-To: <449363@nixpkgs.nixlore.dev>
References: <449363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449363/commits/0a385bc3ab936c54779d52d9f578854a0bc03b77
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 060d880630830e97991953f99a7971b5811707d1)
---
 pkgs/by-name/fi/findup/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fi/findup/package.nix b/pkgs/by-name/fi/findup/package.nix
index 41e60f6df5ad..9f10c1f2130e 100644
--- a/pkgs/by-name/fi/findup/package.nix
+++ b/pkgs/by-name/fi/findup/package.nix
@@ -3,20 +3,23 @@
   stdenv,
   fetchFromGitHub,
   testers,
-  zig_0_14,
+  zig_0_15,
 }:
+let
+  zig = zig_0_15;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "findup";
-  version = "1.1.3";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "booniepepper";
     repo = "findup";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-ZrwEOWoXo1RnujroQDGAv4vqRD0ZSyzo8MEnIbHFrY4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6/rQ4xNfzJQwJgrpvFRuirqlx6fVn7sLXfVRFsG3fUw=";
   };
 
-  nativeBuildInputs = [ zig_0_14.hook ];
+  nativeBuildInputs = [ zig.hook ];
 
   passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
 
