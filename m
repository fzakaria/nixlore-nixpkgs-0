From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sizelint: 0.1.3 -> 0.1.4
Date: Mon, 16 Feb 2026 17:47:54 +0000
Message-ID: <491108.patch.9b3330bf09d7@nixpkgs.nixlore.dev>
In-Reply-To: <491108@nixpkgs.nixlore.dev>
References: <491108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491108/commits/9b3330bf09d708edcb4c8afad7155072918d6cd1
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/a-kenji/sizelint/releases/tag/v0.1.4
---
 pkgs/by-name/si/sizelint/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sizelint/package.nix b/pkgs/by-name/si/sizelint/package.nix
index a0f0b1152951..f42f6c1c7b21 100644
--- a/pkgs/by-name/si/sizelint/package.nix
+++ b/pkgs/by-name/si/sizelint/package.nix
@@ -2,20 +2,23 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  git,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sizelint";
-  version = "0.1.3";
+  version = "0.1.4";
 
   src = fetchFromGitHub {
     owner = "a-kenji";
     repo = "sizelint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-06RJrE0w1Xhj364dUUuYadxleX12mkB8yO+h1QLZhH0=";
+    hash = "sha256-1k1+7fVWhflEKyhOlb7kMn2xqeAM6Y5N9uHtOJvVn4A=";
   };
 
-  cargoHash = "sha256-1kg1xfgzqrbZvazRavM4aW7oyRei9jKW0a+a6z2HLnc=";
+  nativeCheckInputs = [ git ];
+
+  cargoHash = "sha256-Z+pmlp/0LlKfc4QLosePw7TdLFYe6AnAVOJSw2DzlfI=";
 
   meta = {
     description = "Lint your file tree based on file sizes";
