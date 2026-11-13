From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] lasuite-docs-collaboration-server: fix build
Date: Fri, 13 Nov 2026 23:18:11 +0000
Message-ID: <587885.patch.ca6829dde19a@nixpkgs.nixlore.dev>
In-Reply-To: <587885@nixpkgs.nixlore.dev>
References: <587885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587885/commits/ca6829dde19abd6ca2cff6454beaab57f07b6c8e
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove broken symlinks.
Failing Hydra build: https://hydra.nixos.org/build/352610981
ZHF #584347
---
 .../by-name/la/lasuite-docs-collaboration-server/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix b/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix
index e1908c70f4ba..44a4e6f23985 100644
--- a/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix
+++ b/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix
@@ -55,6 +55,11 @@ stdenv.mkDerivation (finalAttrs: {
       --add-flags "$out/lib/servers/y-provider/dist/start-server.js" \
       --set NODE_PATH "$out/lib/node_modules"
 
+    # Rm broken symlinks
+    rm \
+      $out/lib/node_modules/@sentry/nextjs/node_modules/@sentry/bundler-plugins/node_modules/.bin/webpack \
+      $out/lib/node_modules/@sentry/nextjs/node_modules/@sentry/bundler-plugins/node_modules/.bin/rollup
+
     runHook postInstall
   '';
 
