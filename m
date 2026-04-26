From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prettier: pin yarn-berry_4 to 4.9.2
Date: Sun, 26 Apr 2026 16:34:18 +0000
Message-ID: <513733.patch.5dce6e2b39b4@nixpkgs.nixlore.dev>
In-Reply-To: <513733@nixpkgs.nixlore.dev>
References: <513733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513733/commits/5dce6e2b39b4bc7e406aa1e8a24c86bd73193b9c
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prettier/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
index 66a29f0c2660..5275dc09322a 100644
--- a/pkgs/by-name/pr/prettier/package.nix
+++ b/pkgs/by-name/pr/prettier/package.nix
@@ -5,7 +5,7 @@
   nodejs,
   stdenv,
   versionCheckHook,
-  yarn-berry,
+  yarn-berry_4,
   plugins ? [ ],
 }:
 let
@@ -68,6 +68,17 @@ let
         pathAbsoluteNaive -> ${pathAbsoluteNaive}
         pathAbsoluteFallback -> ${pathAbsoluteFallback}
       '' throw "${plugin.pname}: does not provide parse-able entry point";
+
+  yarnVersion = "4.9.2";
+  yarn-berry = yarn-berry_4.overrideAttrs (old: {
+    version = yarnVersion;
+    src = fetchFromGitHub {
+      owner = "yarnpkg";
+      repo = "berry";
+      tag = "@yarnpkg/cli/${yarnVersion}";
+      hash = "sha256-MZB70hgPiQuHHLibhrGZ11vcvtZsCDkqR1NxSq8bXps=";
+    };
+  });
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "prettier";
