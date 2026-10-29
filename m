From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] dokieli: prune deps before install
Date: Thu, 29 Oct 2026 01:01:49 +0000
Message-ID: <580329.patch.6c439445b404@nixpkgs.nixlore.dev>
In-Reply-To: <580329@nixpkgs.nixlore.dev>
References: <580329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580329/commits/6c439445b4047c80e01bb7ea13e35f4de39f6ebb
X-GitHub-Login: OscarLezcano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves ~99mb on install

(cherry picked from commit cc0534c953dad0c57bc7fd4fcbc49d22cf0c37ff)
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
 
