From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cf: make the output deterministic
Date: Sun, 08 Nov 2026 03:18:34 +0000
Message-ID: <584816.patch.cae4015e5037@nixpkgs.nixlore.dev>
In-Reply-To: <584816@nixpkgs.nixlore.dev>
References: <584816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584816/commits/cae4015e50373e4c52bafb2e2f4c30da7cffee34
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pnpm deploy writes the dependencies in package.json and the allowBuilds
in pnpm-workspace.yaml in a nondeterministic order. Sort the former and
drop the latter, which only holds build settings.
---
 pkgs/by-name/cf/cf/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/cf/cf/package.nix b/pkgs/by-name/cf/cf/package.nix
index a79114d8f0f8..39469abbfb23 100644
--- a/pkgs/by-name/cf/cf/package.nix
+++ b/pkgs/by-name/cf/cf/package.nix
@@ -9,6 +9,8 @@
   nodejs,
   makeBinaryWrapper,
   installShellFiles,
+  jq,
+  moreutils,
   autoPatchelfHook,
   patchelfUnstable,
   cacert,
@@ -51,6 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
     pnpmConfigHook
     makeBinaryWrapper
     installShellFiles
+    jq
+    moreutils
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     autoPatchelfHook
@@ -77,6 +81,11 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/bin
     pnpm config set --location=project injectWorkspacePackages true
     pnpm --filter cf --prod deploy $out/lib/cf
+    # pnpm deploy writes these in a nondeterministic order. The workspace
+    # file only holds build settings and is not read at runtime.
+    rm $out/lib/cf/pnpm-workspace.yaml
+    jq '.dependencies |= (to_entries | sort_by(.key) | from_entries)' \
+      $out/lib/cf/package.json | sponge $out/lib/cf/package.json
     # Replace workerd's postinstall copy with a link to its platform package.
     for workerd in $out/lib/cf/node_modules/.pnpm/workerd@*/node_modules/workerd; do
       ln -sfr "$workerd"/../@cloudflare/workerd-*/bin/workerd "$workerd/bin/workerd"
