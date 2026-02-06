From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/68] totp-cli: refactor
Date: Fri, 06 Feb 2026 21:30:30 +0000
Message-ID: <487760.patch.4bd43e3bc11d@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/4bd43e3bc11dd09e08281019bdd8d8e8c68a297a
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/to/totp-cli/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/to/totp-cli/package.nix b/pkgs/by-name/to/totp-cli/package.nix
index 8d61ba65aae8..fe1ec8b4e445 100644
--- a/pkgs/by-name/to/totp-cli/package.nix
+++ b/pkgs/by-name/to/totp-cli/package.nix
@@ -4,17 +4,15 @@
   fetchFromGitHub,
   installShellFiles,
 }:
-let
+
+buildGoModule (finalAttrs: {
   pname = "totp-cli";
   version = "1.9.2";
-in
-buildGoModule {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "yitsushi";
     repo = "totp-cli";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-JPS4LXEgFM+RJhJG9w/SmEYmq6kILie139UrFGyZ2q0=";
   };
 
@@ -35,4 +33,4 @@ buildGoModule {
     maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
     mainProgram = "totp-cli";
   };
-}
+})
