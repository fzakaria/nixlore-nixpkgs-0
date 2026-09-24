From: "Ian Holloway" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-code: keep Darwin builds sandboxed
Date: Thu, 24 Sep 2026 20:21:51 +0000
Message-ID: <566625.patch.5ddd0e460205@nixpkgs.nixlore.dev>
In-Reply-To: <566625@nixpkgs.nixlore.dev>
References: <566625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566625/commits/5ddd0e460205c87d891c4c87831eab7e393af0b5
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/cl/claude-code/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
index 8b7534558b70..a1c0ac8f9da5 100644
--- a/pkgs/by-name/cl/claude-code/package.nix
+++ b/pkgs/by-name/cl/claude-code/package.nix
@@ -35,7 +35,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontUnpack = true;
   dontBuild = true;
-  __noChroot = stdenv.hostPlatform.isDarwin;
   # otherwise the bun runtime is executed instead of the binary
   dontStrip = true;
 
