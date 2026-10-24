From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hedgedoc: prune deps before install
Date: Sat, 24 Oct 2026 04:34:40 +0000
Message-ID: <578166.patch.d1a5c3a8319a@nixpkgs.nixlore.dev>
In-Reply-To: <578166@nixpkgs.nixlore.dev>
References: <578166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578166/commits/d1a5c3a8319ae61d61303e7d3537de4df0c70787
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves ~275mb on install
---
 pkgs/by-name/he/hedgedoc/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/he/hedgedoc/package.nix b/pkgs/by-name/he/hedgedoc/package.nix
index fc5e594c8e95..0a73c3c2f2c7 100644
--- a/pkgs/by-name/he/hedgedoc/package.nix
+++ b/pkgs/by-name/he/hedgedoc/package.nix
@@ -68,6 +68,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
+  # Prune non-prod deps before install to save space
+  preInstall = ''
+    yarn workspaces focus -A --production
+  '';
+
   installPhase = ''
     runHook preInstall
 
