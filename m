From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fish-lsp: prune dependencies before installing
Date: Wed, 14 Jan 2026 17:39:39 +0000
Message-ID: <480098.patch.c9fb13d5c98e@nixpkgs.nixlore.dev>
In-Reply-To: <480098@nixpkgs.nixlore.dev>
References: <480098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480098/commits/c9fb13d5c98e52208473be34823cca68a1b588e3
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fish-lsp/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/fi/fish-lsp/package.nix b/pkgs/by-name/fi/fish-lsp/package.nix
index adc8b7de4824..eeafb87393e4 100644
--- a/pkgs/by-name/fi/fish-lsp/package.nix
+++ b/pkgs/by-name/fi/fish-lsp/package.nix
@@ -53,6 +53,10 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
+    rm -rf node_modules
+    yarn install --frozen-lockfile --force --production=true --ignore-engines \
+      --ignore-platform --ignore-scripts --no-progress --non-interactive --offline
+
     mkdir -p $out/share/fish-lsp
     cp -r . $out/share/fish-lsp
 
