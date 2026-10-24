From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devcontainer: prune deps before install
Date: Sat, 24 Oct 2026 04:10:17 +0000
Message-ID: <578159.patch.4c7b2f693e6d@nixpkgs.nixlore.dev>
In-Reply-To: <578159@nixpkgs.nixlore.dev>
References: <578159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578159/commits/4c7b2f693e6d8f4104a8de9ae6b12c38297e4978
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves ~80mb on install
---
 pkgs/by-name/de/devcontainer/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/de/devcontainer/package.nix b/pkgs/by-name/de/devcontainer/package.nix
index c38113e2a52c..8fe088e0d2a8 100644
--- a/pkgs/by-name/de/devcontainer/package.nix
+++ b/pkgs/by-name/de/devcontainer/package.nix
@@ -56,6 +56,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
+  # Prune non-production deps before install to save space
+  preInstall = ''
+    yarn install --ignore-scripts --frozen-lockfile --offline --production=true
+  '';
+
   installPhase = ''
     runHook preInstall
 
