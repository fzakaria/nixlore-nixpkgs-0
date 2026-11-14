From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sish: migrate to versionCheckHook
Date: Sat, 14 Nov 2026 12:27:59 +0000
Message-ID: <588129.patch.07f4d9a19386@nixpkgs.nixlore.dev>
In-Reply-To: <588129@nixpkgs.nixlore.dev>
References: <588129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588129/commits/07f4d9a19386fe19971802841f697a2fface95be
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sish/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/si/sish/package.nix b/pkgs/by-name/si/sish/package.nix
index 50f1c705cd4f..26bc0828a2f1 100644
--- a/pkgs/by-name/si/sish/package.nix
+++ b/pkgs/by-name/si/sish/package.nix
@@ -2,8 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  testers,
-  sish,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -27,11 +26,9 @@ buildGoModule (finalAttrs: {
     "-X=github.com/antoniomika/sish/cmd.Version=${finalAttrs.version}"
   ];
 
-  passthru.tests = {
-    version = testers.testVersion {
-      package = sish;
-    };
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
 
   meta = {
     description = "HTTP(S)/WS(S)/TCP Tunnels to localhost";
