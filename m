From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dokieli: prune deps before install
Date: Sat, 24 Oct 2026 04:08:00 +0000
Message-ID: <578157.patch.cc0534c953da@nixpkgs.nixlore.dev>
In-Reply-To: <578157@nixpkgs.nixlore.dev>
References: <578157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578157/commits/cc0534c953dad0c57bc7fd4fcbc49d22cf0c37ff
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves ~99mb on install
---
 pkgs/by-name/do/dokieli/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
index 6cb45e4d6366..a119ad4be854 100644
--- a/pkgs/by-name/do/dokieli/package.nix
+++ b/pkgs/by-name/do/dokieli/package.nix
@@ -25,6 +25,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ZwK+MxrTodDvvJuQCIhcDkluor4ri856m/WhcVRwfzo=";
   };
 
+  # fails in `preInstall` without doing this
+  postPatch = ''
+    substituteInPlace package.json \
+      --replace-fail "postinstall" "dont-postinstall"
+  '';
+
   missingHashes = ./missing-hashes.json;
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
@@ -39,6 +45,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
+  # Save space by removing non-production deps before install
+  preInstall = ''
+    yarn workspaces focus -A --production
+  '';
+
   installPhase = ''
     runHook preInstall
 
