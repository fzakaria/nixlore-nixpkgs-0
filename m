From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] alterx: add nix-update-script
Date: Sun, 23 Aug 2026 12:17:43 +0000
Message-ID: <555726.patch.e20236b3cdc9@nixpkgs.nixlore.dev>
In-Reply-To: <555726@nixpkgs.nixlore.dev>
References: <555726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555726/commits/e20236b3cdc9a6c793bfc7fba36a3202209bdd77
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alterx/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/al/alterx/package.nix b/pkgs/by-name/al/alterx/package.nix
index 34a33e0123ba..6742a1aef38c 100644
--- a/pkgs/by-name/al/alterx/package.nix
+++ b/pkgs/by-name/al/alterx/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
   versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
@@ -32,6 +33,8 @@ buildGoModule (finalAttrs: {
 
   versionCheckKeepEnvironment = [ "HOME" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Fast and customizable subdomain wordlist generator using DSL";
     homepage = "https://github.com/projectdiscovery/alterx";
