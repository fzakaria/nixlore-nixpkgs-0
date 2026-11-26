From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paseo-hub: 0.11.0 -> 0.12.0
Date: Thu, 26 Nov 2026 15:43:57 +0000
Message-ID: <593696.patch.5f0b116f5908@nixpkgs.nixlore.dev>
In-Reply-To: <593696@nixpkgs.nixlore.dev>
References: <593696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593696/commits/5f0b116f5908e06dd9f1a70370a9997d3dea893d
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/getpaseo/hub/blob/refs/tags/v0.12.0/CHANGELOG.md
---
 pkgs/by-name/pa/paseo-hub/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pa/paseo-hub/package.nix b/pkgs/by-name/pa/paseo-hub/package.nix
index c1554c5abb7d..931cc1cb0ea2 100644
--- a/pkgs/by-name/pa/paseo-hub/package.nix
+++ b/pkgs/by-name/pa/paseo-hub/package.nix
@@ -8,7 +8,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "paseo-hub";
-  version = "0.11.0";
+  version = "0.12.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -17,16 +17,11 @@ buildNpmPackage (finalAttrs: {
     owner = "getpaseo";
     repo = "hub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tsNlfJ62YktCzkzAcQMhEOozrNQlpEiZe7iwwqAooGo=";
+    hash = "sha256-5KzNym+kvRwwgsZryDTrhmarOAt8YQS1eTfCzPa4l1s=";
   };
 
-  # upstream has an invalid dep https://github.com/getpaseo/hub/pull/149
-  postPatch = ''
-    substituteInPlace package-lock.json --replace-fail hubflare cloudflare
-  '';
-
   nodejs = nodejs_26;
-  npmDepsHash = "sha256-PwY5yyviELORn6N3Benr5vi7F7UtfocFnrMGZBd9/Vw=";
+  npmDepsHash = "sha256-yEkTWWmtfO+G4vqBuL8wcGP3jwLqZ7KqGHmFEqv7gLM=";
 
   passthru.updateScript = nix-update-script { };
 
