From: "Nikita Pedorich" <pedorich.n@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] papra: 26.6.1 -> 26.7.1
Date: Sat, 14 Nov 2026 11:48:11 +0000
Message-ID: <588098.patch.2b5cd6847f50@nixpkgs.nixlore.dev>
In-Reply-To: <588098@nixpkgs.nixlore.dev>
References: <588098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588098/commits/2b5cd6847f50e9c6992f752f69a4c86c0ea791cf
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (DeepSeek V4.1 Flash, deepseek-v4.1-flash)
---
 pkgs/by-name/pa/papra/package.nix | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pa/papra/package.nix b/pkgs/by-name/pa/papra/package.nix
index 70bae8dc7265..7f213f840e34 100644
--- a/pkgs/by-name/pa/papra/package.nix
+++ b/pkgs/by-name/pa/papra/package.nix
@@ -23,24 +23,30 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "papra";
-  version = "26.6.1";
+  version = "26.7.1";
 
   src = fetchFromGitHub {
     owner = "papra-hq";
     repo = "papra";
     tag = "@papra/app@${finalAttrs.version}";
-    hash = "sha256-4Kcfv6bcKM7SXTmKn0cjXjhUXEZSypSFWyr7jIP/4+E=";
+    hash = "sha256-LiGEo+aANVJdBnGDuU/2Iir8gSTYHcbCqAHPMnKvg8E=";
   };
 
+  pnpmWorkspaces = [
+    "@papra/app-client..."
+    "@papra/app-server..."
+  ];
+
   pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs) pname version src;
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      pnpmWorkspaces
+      ;
     pnpm = pnpm;
     fetcherVersion = 4;
-    hash = "sha256-1Iv8vvGFQuxBFM8YB8sYulmU4SxE4G9Yyh67BBzEoZo=";
-    pnpmWorkspaces = [
-      "@papra/app-client..."
-      "@papra/app-server..."
-    ];
+    hash = "sha256-iZIZFRjzeLUSKneyGwX++IUDgIZ079JgNo74RcHh/4E=";
   };
 
   nativeBuildInputs = [
