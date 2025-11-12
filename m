From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tkey-ssh-agent: Remove redundant passthru.tests
Date: Wed, 12 Nov 2025 22:01:47 +0000
Message-ID: <461060.patch.d0312869279f@nixpkgs.nixlore.dev>
In-Reply-To: <461060@nixpkgs.nixlore.dev>
References: <461060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461060/commits/d0312869279fe9bc09b4d547f4b44bcb9a778e1e
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tk/tkey-ssh-agent/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/tk/tkey-ssh-agent/package.nix b/pkgs/by-name/tk/tkey-ssh-agent/package.nix
index 87ffeb31f893..b6cb3b4b9c56 100644
--- a/pkgs/by-name/tk/tkey-ssh-agent/package.nix
+++ b/pkgs/by-name/tk/tkey-ssh-agent/package.nix
@@ -3,8 +3,6 @@
   fetchFromGitHub,
   buildGoModule,
   gitUpdater,
-  testers,
-  tkey-ssh-agent,
   versionCheckHook,
 }:
 
@@ -32,11 +30,6 @@ buildGoModule (finalAttrs: {
 
   passthru = {
     updateScript = gitUpdater { rev-prefix = "v"; };
-    tests = {
-      tkey-ssh-agent-version = testers.testVersion {
-        package = tkey-ssh-agent;
-      };
-    };
   };
 
   nativeInstallCheckInputs = [
