From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] natscli: modernize versionCheckHook usage
Date: Mon, 13 Oct 2025 20:51:09 +0000
Message-ID: <451792.patch.27aa52ac8dcd@nixpkgs.nixlore.dev>
In-Reply-To: <451792@nixpkgs.nixlore.dev>
References: <451792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451792/commits/27aa52ac8dcdf5ee904a3e11c472f48a84c22f5c
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binary exposed via mainProgram and the one referenced in versionCheckProgram are the same, so the latter can simply be dropped.
Additionally provide versionCheckProgramArg so that --help isn't needlessly invoked
---
 pkgs/by-name/na/natscli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/na/natscli/package.nix b/pkgs/by-name/na/natscli/package.nix
index 74152326dd38..14f3fee1db43 100644
--- a/pkgs/by-name/na/natscli/package.nix
+++ b/pkgs/by-name/na/natscli/package.nix
@@ -36,7 +36,7 @@ buildGoModule rec {
   '';
 
   doInstallCheck = true;
-  versionCheckProgram = "${placeholder "out"}/bin/nats";
+  versionCheckProgramArg = "--version";
 
   meta = {
     description = "NATS Command Line Interface";
