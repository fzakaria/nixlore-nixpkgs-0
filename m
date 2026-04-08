From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentofu: 1.11.5 -> 1.11.6
Date: Wed, 08 Apr 2026 22:45:23 +0000
Message-ID: <508097.patch.6cc4c210ad2b@nixpkgs.nixlore.dev>
In-Reply-To: <508097@nixpkgs.nixlore.dev>
References: <508097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508097/commits/6cc4c210ad2b5be399fdd26c3c39eda54bb699d9
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/opentofu/opentofu/compare/v1.11.5...v1.11.6

Changelog: https://github.com/opentofu/opentofu/blob/v1.11.6/CHANGELOG.md
---
 pkgs/by-name/op/opentofu/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/op/opentofu/package.nix b/pkgs/by-name/op/opentofu/package.nix
index d7ddf8d9b774..218ad44ab8f9 100644
--- a/pkgs/by-name/op/opentofu/package.nix
+++ b/pkgs/by-name/op/opentofu/package.nix
@@ -16,13 +16,13 @@
 let
   package = buildGoModule rec {
     pname = "opentofu";
-    version = "1.11.5";
+    version = "1.11.6";
 
     src = fetchFromGitHub {
       owner = "opentofu";
       repo = "opentofu";
       tag = "v${version}";
-      hash = "sha256-XosT6Ccnp2qqrJyqeFawLx7ckpGAOhiMNLiw5LTLxg0=";
+      hash = "sha256-H+noiYY/Nv7DfUTWbvsCnKbjOc2494FVn7Fqos/3ThU=";
     };
 
     vendorHash = "sha256-WO5OtKwluks5nuSHJ4NO1+EKhtCrJE9MuMGmu5fYKM4=";
@@ -33,10 +33,6 @@ let
       "github.com/opentofu/opentofu/version.dev=no"
     ];
 
-    postPatch = ''
-      substituteInPlace go.mod --replace-fail 'go 1.25.6' 'go 1.25.5'
-    '';
-
     nativeBuildInputs = [ installShellFiles ];
     patches = [ ./provider-path-0_15.patch ];
 
