From: "Patrizio Bekerle" <patrizio@bekerle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zerobyte: fix build reproducibility
Date: Thu, 05 Nov 2026 07:55:21 +0000
Message-ID: <583504.patch.8ae19b55be07@nixpkgs.nixlore.dev>
In-Reply-To: <583504@nixpkgs.nixlore.dev>
References: <583504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583504/commits/8ae19b55be07f6affb9fcf0650ec7ca6a4c54510
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nitro embeds the current build time and public asset modification times
in its generated output. Its parallel asset processing also makes the
serialized asset order depend on completion order.

Use SOURCE_DATE_EPOCH for the embedded timestamps and sort the completed
asset map before serialization. Apply the substitutions after copying
node_modules so the fixed-output dependency hash remains unchanged.

Verified with sandboxed builds on x86_64-linux:
  nix-build . -A zerobyte --no-out-link
  nix-build . -A zerobyte --check --keep-failed --no-out-link

The rebuild check produced bit-for-bit identical outputs.

Resolves https://github.com/NixOS/nixpkgs/issues/583268

Assisted-by: OpenCode (GPT-6.1 Sol)
---
 pkgs/by-name/ze/zerobyte/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ze/zerobyte/package.nix b/pkgs/by-name/ze/zerobyte/package.nix
index 2815066868ec..021cb5fd49d1 100644
--- a/pkgs/by-name/ze/zerobyte/package.nix
+++ b/pkgs/by-name/ze/zerobyte/package.nix
@@ -109,6 +109,13 @@ stdenv.mkDerivation (finalAttrs: {
     chmod -R u+w ./node_modules ./packages
     patchShebangs --build ./node_modules
 
+    # Nitro embeds build and asset timestamps, and collects assets in parallel.
+    # Use a stable timestamp and sort the completed asset map before serializing.
+    substituteInPlace node_modules/nitro/dist/_build/common.mjs \
+      --replace-fail 'new Date()).toJSON()' 'new Date(Number(process.env.SOURCE_DATE_EPOCH) * 1000)).toJSON()' \
+      --replace-fail 'stat.mtime.toJSON()' 'new Date(Number(process.env.SOURCE_DATE_EPOCH) * 1000).toJSON()' \
+      --replace-fail 'JSON.stringify(assets, null, 2)' 'JSON.stringify(Object.fromEntries(Object.keys(assets).sort().map((id) => [id, assets[id]])), null, 2)'
+
     runHook postConfigure
   '';
 
