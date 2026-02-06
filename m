From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/68] saucectl: refactor
Date: Fri, 06 Feb 2026 21:30:24 +0000
Message-ID: <487760.patch.dd987f113503@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/dd987f113503b6816a4762e93c7dec7a9954fafb
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/sa/saucectl/package.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sa/saucectl/package.nix b/pkgs/by-name/sa/saucectl/package.nix
index eea8b9c64ba8..14e734e39317 100644
--- a/pkgs/by-name/sa/saucectl/package.nix
+++ b/pkgs/by-name/sa/saucectl/package.nix
@@ -3,23 +3,21 @@
   buildGoModule,
   fetchFromGitHub,
 }:
-let
+
+buildGoModule (finalAttrs: {
   pname = "saucectl";
   version = "0.198.0";
-in
-buildGoModule {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "saucelabs";
     repo = "saucectl";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-l9iiMyL1OgjmWj2qbzQAobi+DFoecueaRP2SV6KGbn4=";
   };
 
   ldflags = [
-    "-X github.com/saucelabs/saucectl/internal/version.Version=${version}"
-    "-X github.com/saucelabs/saucectl/internal/version.GitCommit=${version}"
+    "-X github.com/saucelabs/saucectl/internal/version.Version=${finalAttrs.version}"
+    "-X github.com/saucelabs/saucectl/internal/version.GitCommit=${finalAttrs.version}"
   ];
 
   vendorHash = "sha256-n/GblPFolUD+noxGI4yZbOGdAUxM0DXtpCybS+E0k3I=";
@@ -28,10 +26,10 @@ buildGoModule {
 
   meta = {
     description = "Command line interface for the Sauce Labs platform";
-    changelog = "https://github.com/saucelabs/saucectl/releases/tag/v${version}";
+    changelog = "https://github.com/saucelabs/saucectl/releases/tag/v${finalAttrs.version}";
     homepage = "https://github.com/saucelabs/saucectl";
     license = lib.licenses.apsl20;
     maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
     mainProgram = "saucectl";
   };
-}
+})
