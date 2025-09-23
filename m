From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scaleway-cli: 2.42.0 -> 2.43.0
Date: Tue, 23 Sep 2025 17:46:26 +0000
Message-ID: <445594.patch.c2013e62fbdc@nixpkgs.nixlore.dev>
In-Reply-To: <445594@nixpkgs.nixlore.dev>
References: <445594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445594/commits/c2013e62fbdc1705109291da4e933f2c47f5e1a4
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scaleway-cli/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sc/scaleway-cli/package.nix b/pkgs/by-name/sc/scaleway-cli/package.nix
index d4ea3049fe43..1edca013397b 100644
--- a/pkgs/by-name/sc/scaleway-cli/package.nix
+++ b/pkgs/by-name/sc/scaleway-cli/package.nix
@@ -2,25 +2,25 @@
   lib,
   fetchFromGitHub,
   buildGoModule,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule rec {
   pname = "scaleway-cli";
-  version = "2.42.0";
+  version = "2.43.0";
 
   src = fetchFromGitHub {
     owner = "scaleway";
     repo = "scaleway-cli";
     rev = "v${version}";
-    sha256 = "sha256-bLttAE8IXTeIZ70wxBGxwozI2DVrdFnHdrCS3PL9UHA=";
+    sha256 = "sha256-pUHsaHPNYT+pKn/Qh+AUyYBFkTmWELMoa69jHR52cYw=";
   };
 
-  vendorHash = "sha256-ivjTL/eiQmj8228VYlgoRzjw9pt6QiwnsXKyjIXfc3M=";
+  vendorHash = "sha256-6pxpUO3ead5gzmv7YiBP2+bcxF88QxPTzCLGsHDM4fA=";
 
   ldflags = [
     "-w"
-    "-extldflags"
-    "-static"
+    "-s"
     "-X main.Version=${version}"
     "-X main.GitCommit=ref/tags/${version}"
     "-X main.GitBranch=HEAD"
@@ -46,6 +46,8 @@ buildGoModule rec {
       --replace-warn "TestSdkStandardErrors" "SkipSdkStandardErrors"
   '';
 
+  nativeBuildInputs = [ writableTmpDirAsHomeHook ];
+
   doInstallCheck = true;
 
   installCheckPhase = ''
