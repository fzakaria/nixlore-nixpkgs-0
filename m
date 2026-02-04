From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sish: migrate to versionCheckHook
Date: Wed, 04 Feb 2026 17:35:42 +0000
Message-ID: <486990.patch.66ff5a29b437@nixpkgs.nixlore.dev>
In-Reply-To: <486990@nixpkgs.nixlore.dev>
References: <486990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486990/commits/66ff5a29b4378c5eabb9fd1f37470811269a5d94
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sish/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/si/sish/package.nix b/pkgs/by-name/si/sish/package.nix
index ca569d5c0def..4ed884652cd4 100644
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
     "-X=github.com/antoniomika/sish/cmd.Version=${finalAttrs.src.tag}"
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
