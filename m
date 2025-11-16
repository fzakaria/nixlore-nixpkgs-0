From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] license-cli: add updateScript
Date: Sun, 16 Nov 2025 19:37:38 +0000
Message-ID: <462337.patch.43d60147a60e@nixpkgs.nixlore.dev>
In-Reply-To: <462337@nixpkgs.nixlore.dev>
References: <462337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462337/commits/43d60147a60e2f7387337959a742cfafb5f0a970
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/license-cli/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/license-cli/package.nix b/pkgs/by-name/li/license-cli/package.nix
index b73874bb0efb..7d8057113a14 100644
--- a/pkgs/by-name/li/license-cli/package.nix
+++ b/pkgs/by-name/li/license-cli/package.nix
@@ -5,6 +5,7 @@
   installShellFiles,
   scdoc,
   makeWrapper,
+  nix-update-script,
 
   # Script dependencies.
   fzf,
@@ -55,6 +56,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       }
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://git.sr.ht/~zethra/license";
     description = "Command-line tool to easily add license to your project";
