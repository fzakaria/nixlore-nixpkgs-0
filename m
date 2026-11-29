From: "EntropyRoot" <280121182+EntropyRoot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vault: fix missing PATH separator in the Linux wrapper
Date: Sun, 29 Nov 2026 09:46:30 +0000
Message-ID: <594965.patch.022cca29eb69@nixpkgs.nixlore.dev>
In-Reply-To: <594965@nixpkgs.nixlore.dev>
References: <594965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594965/commits/022cca29eb697c97ad489627c97d30aed1870173
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
(cherry picked from commit 04ca6ba3a23a5cc4851f349534b8d28b27fe56e2)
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
