From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bash-language-server: add 'passthru.updateScript'
Date: Thu, 17 Sep 2026 10:58:26 +0000
Message-ID: <564172.patch.4e875af74b7d@nixpkgs.nixlore.dev>
In-Reply-To: <564172@nixpkgs.nixlore.dev>
References: <564172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564172/commits/4e875af74b7d2609a6734a92dcf726e489306ca7
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bash-language-server/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ba/bash-language-server/package.nix b/pkgs/by-name/ba/bash-language-server/package.nix
index 8a544e792380..25082728cfd9 100644
--- a/pkgs/by-name/ba/bash-language-server/package.nix
+++ b/pkgs/by-name/ba/bash-language-server/package.nix
@@ -9,6 +9,7 @@
   makeBinaryWrapper,
   shellcheck,
   versionCheckHook,
+  nix-update-script,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "bash-language-server";
@@ -79,6 +80,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   doInstallCheck = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Language server for Bash";
     homepage = "https://github.com/bash-lsp/bash-language-server";
