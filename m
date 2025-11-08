From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gatsby-cli: fix updateScript
Date: Sat, 08 Nov 2025 05:06:38 +0000
Message-ID: <459666.patch.47f7f0d070d5@nixpkgs.nixlore.dev>
In-Reply-To: <459666@nixpkgs.nixlore.dev>
References: <459666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459666/commits/47f7f0d070d5ba31b62c904e00a82473ba0f4f29
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gatsby-cli/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ga/gatsby-cli/package.nix b/pkgs/by-name/ga/gatsby-cli/package.nix
index c1d7a6bbe4ef..e9779794caa0 100644
--- a/pkgs/by-name/ga/gatsby-cli/package.nix
+++ b/pkgs/by-name/ga/gatsby-cli/package.nix
@@ -68,8 +68,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = nix-update-script {
     extraArgs = [
+      # Fixes an error with having too many versions available
+      "--use-github-releases"
       "--version-regex"
-      "'gatsby-cli@(.*)'"
+      "gatsby@(.*)"
     ];
   };
 
