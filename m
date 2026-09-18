From: "Georgi Dimitrov" <georgijd92@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] panvimdoc: add updateScript
Date: Fri, 18 Sep 2026 17:10:32 +0000
Message-ID: <564658.patch.46210330765a@nixpkgs.nixlore.dev>
In-Reply-To: <564658@nixpkgs.nixlore.dev>
References: <564658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564658/commits/46210330765a1944c9e9be707bc6634a9bf8ddee
X-GitHub-Login: geodimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/panvimdoc/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pa/panvimdoc/package.nix b/pkgs/by-name/pa/panvimdoc/package.nix
index e0ef42fe67b4..475ef95d23e2 100644
--- a/pkgs/by-name/pa/panvimdoc/package.nix
+++ b/pkgs/by-name/pa/panvimdoc/package.nix
@@ -6,6 +6,7 @@
   vim,
   neovim-unwrapped,
   makeWrapper,
+  nix-update-script,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -39,6 +40,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     }
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Write documentation in pandoc markdown. Generate documentation in vimdoc";
     homepage = "https://github.com/kdheepak/panvimdoc";
