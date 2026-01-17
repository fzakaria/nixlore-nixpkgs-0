From: "Ratchanan Srirattanamet" <peathot@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kimai: (re-)enable Composer plugins and asset install; fix running Kimai
Date: Sat, 17 Jan 2026 18:03:24 +0000
Message-ID: <481106.patch.fb03911709e8@nixpkgs.nixlore.dev>
In-Reply-To: <481106@nixpkgs.nixlore.dev>
References: <481106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481106/commits/fb03911709e826278f53ea622d4aae073d345445
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`composerNoPlugins = false` allow plugin from Symphony, Kimai's
dependency, to create `autoload_runtime.php`. Meanwhile, asset install
step in `postInstall` script copies certain static assets to its final
position.

Both were disabled as part of PR 459254 [^1].

[^1]: https://github.com/NixOS/nixpkgs/pull/459254 ("build-support/php:
      improve PHP builder stability")
---
 pkgs/by-name/ki/kimai/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ki/kimai/package.nix b/pkgs/by-name/ki/kimai/package.nix
index b7c2fc536a66..8e5f8cc7d2fd 100644
--- a/pkgs/by-name/ki/kimai/package.nix
+++ b/pkgs/by-name/ki/kimai/package.nix
@@ -40,6 +40,7 @@ php.buildComposerProject2 (finalAttrs: {
 
   vendorHash = "sha256-3/LT5HjCpnO3Sz+NshrSMTujtYka0FMyT56qmiEi2t4=";
 
+  composerNoPlugins = false;
   postInstall = ''
     # Make available the console utility, as Kimai doesn't list this in
     # composer.json.
@@ -48,7 +49,7 @@ php.buildComposerProject2 (finalAttrs: {
 
     # Install bundled assets. This is normally done in the `composer install`
     # post-install script, but it's being skipped.
-    # (cd "$out"/share/php/kimai && php ./bin/console assets:install)
+    (cd "$out"/share/php/kimai && php ./bin/console assets:install)
   '';
 
   passthru.tests = {
