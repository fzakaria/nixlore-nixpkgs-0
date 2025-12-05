From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dgop: switch to finalAttrs
Date: Fri, 05 Dec 2025 17:15:27 +0000
Message-ID: <468174.patch.9053a25e0658@nixpkgs.nixlore.dev>
In-Reply-To: <468174@nixpkgs.nixlore.dev>
References: <468174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468174/commits/9053a25e06581cb5dd9902228e40e50335d32274
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dg/dgop/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/dg/dgop/package.nix b/pkgs/by-name/dg/dgop/package.nix
index cb04ca653be3..406d29a53772 100644
--- a/pkgs/by-name/dg/dgop/package.nix
+++ b/pkgs/by-name/dg/dgop/package.nix
@@ -6,14 +6,14 @@
   nix-update-script,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "dgop";
   version = "0.1.11";
 
   src = fetchFromGitHub {
     owner = "AvengeMedia";
     repo = "dgop";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-QhzRn7pYN35IFpKjjxJAj3GPJECuC+VLhoGem3ezycc=";
   };
 
@@ -22,7 +22,7 @@ buildGoModule rec {
   ldflags = [
     "-w"
     "-s"
-    "-X main.Version=${version}"
+    "-X main.Version=${finalAttrs.version}"
   ];
 
   nativeBuildInputs = [ installShellFiles ];
@@ -43,10 +43,10 @@ buildGoModule rec {
   meta = {
     description = "API & CLI for System & Process Monitoring";
     homepage = "https://github.com/AvengeMedia/dgop";
-    changelog = "https://github.com/AvengeMedia/dgop/releases/tag/v${version}";
+    changelog = "https://github.com/AvengeMedia/dgop/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ luckshiba ];
     mainProgram = "dgop";
     platforms = lib.platforms.unix;
   };
-}
+})
