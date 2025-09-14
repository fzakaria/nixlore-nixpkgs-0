From: "edef" <edef@edef.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrangler: don't strip text files
Date: Sun, 14 Sep 2025 20:11:48 +0000
Message-ID: <442990.patch.ad60b6f0ab5b@nixpkgs.nixlore.dev>
In-Reply-To: <442990@nixpkgs.nixlore.dev>
References: <442990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442990/commits/ad60b6f0ab5b71f6b80611c733f147ef4a12cdbb
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my Darwin system, this empirically cuts about 70% off total build
duration, by reducing the time spent in fixupPhase from ~27m to ~5m.
---
 pkgs/by-name/wr/wrangler/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
index e52ab9e27165..cd95081a8268 100644
--- a/pkgs/by-name/wr/wrangler/package.nix
+++ b/pkgs/by-name/wr/wrangler/package.nix
@@ -105,6 +105,12 @@ stdenv.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
+
+  preFixup = ''
+    # fixupPhase spends a lot of time trying to strip text files, which is especially slow on Darwin
+    stripExclude+=("*.js" "*.ts" "*.map" "*.json" "*.md")
+  '';
+
   meta = {
     description = "Command-line interface for all things Cloudflare Workers";
     homepage = "https://github.com/cloudflare/workers-sdk#readme";
