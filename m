From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lasuite-docs-collaboration-server: prune deps before install
Date: Sat, 24 Oct 2026 04:51:32 +0000
Message-ID: <578170.patch.07cd29833cf7@nixpkgs.nixlore.dev>
In-Reply-To: <578170@nixpkgs.nixlore.dev>
References: <578170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578170/commits/07cd29833cf760f4ee622bd4d74046909f7674c7
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves ~1.8GB on install
---
 pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix b/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix
index 4fcd1c52da5d..817f8032bdde 100644
--- a/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix
+++ b/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix
@@ -41,6 +41,10 @@ stdenv.mkDerivation (finalAttrs: {
   yarnBuildScript = "COLLABORATION_SERVER";
   yarnBuildFlags = "run build";
 
+  preInstall = ''
+    yarn install --force --ignore-scripts --production=true --offline --ignore-engines --frozen-lockfile
+  '';
+
   installPhase = ''
     runHook preInstall
 
