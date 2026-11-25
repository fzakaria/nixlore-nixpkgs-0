From: "EntropyRoot" <280121182+EntropyRoot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vault: fix missing PATH separator in the Linux wrapper
Date: Wed, 25 Nov 2026 05:52:46 +0000
Message-ID: <592838.patch.04ca6ba3a23a@nixpkgs.nixlore.dev>
In-Reply-To: <592838@nixpkgs.nixlore.dev>
References: <592838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592838/commits/04ca6ba3a23a5cc4851f349534b8d28b27fe56e2
X-GitHub-Login: EntropyRoot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/va/vault/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/va/vault/package.nix b/pkgs/by-name/va/vault/package.nix
index b0cf5763a5ae..8e3fa927f27b 100644
--- a/pkgs/by-name/va/vault/package.nix
+++ b/pkgs/by-name/va/vault/package.nix
@@ -51,7 +51,7 @@ buildGoModule (finalAttrs: {
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     wrapProgram $out/bin/vault \
-      --prefix PATH ${
+      --prefix PATH : ${
         lib.makeBinPath [
           gawk
           glibc
