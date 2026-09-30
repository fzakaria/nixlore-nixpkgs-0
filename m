From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cdxgen: 13.2.0 -> 13.7.0
Date: Wed, 30 Sep 2026 06:24:47 +0000
Message-ID: <568503.patch.1e2801bc18c7@nixpkgs.nixlore.dev>
In-Reply-To: <568503@nixpkgs.nixlore.dev>
References: <568503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568503/commits/1e2801bc18c7b930426e55822323f4e0e272ed19
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/cdxgen/cdxgen/releases/tag/v13.7.0
Diff: https://github.com/cdxgen/cdxgen/compare/v13.2.0...v13.7.0
---
 pkgs/by-name/cd/cdxgen/package.nix | 28 ++++++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cd/cdxgen/package.nix b/pkgs/by-name/cd/cdxgen/package.nix
index b7d0621cdac8..58dc65c85e56 100644
--- a/pkgs/by-name/cd/cdxgen/package.nix
+++ b/pkgs/by-name/cd/cdxgen/package.nix
@@ -15,13 +15,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "cdxgen";
-  version = "13.2.0";
+  version = "13.7.0";
 
   src = fetchFromGitHub {
     owner = "cdxgen";
     repo = "cdxgen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mOCLKCpxSBqIk3VN5IBIW3SxZWYT2mD8nF197D1VELc=";
+    hash = "sha256-Eb16kAfv0V3qK53DzTZywhIsGm0WaaZq55Xbr0UnZ08=";
   };
 
   nativeBuildInputs = [
@@ -35,15 +35,31 @@ stdenv.mkDerivation (finalAttrs: {
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_12;
-    fetcherVersion = 4;
-    hash = "sha256-xgxO0AgtAKyVIpqaEDtaYK0Tzx+JD+rZvTXLcLyg94I=";
+    fetcherVersion = 5;
+    hash = "sha256-25R8YQ115BvNiC8nmDpfDyiExeTXkfIDLmnw+yoXPuQ=";
   };
 
   installPhase = ''
     runHook preInstall
 
-    # Remove development dependencies to shrink closure size
-    CI=true pnpm prune --prod --ignore-scripts
+    # `pnpm prune` doesn't support monorepos, and with pnpm 12 it also tries
+    # to verify the lockfile against supply-chain policies over the network.
+    # Reinstall production dependencies only instead, as `pnpm prune --help`
+    # recommends for monorepos.
+    rm -rf node_modules
+    pnpm install \
+      --config.trust-lockfile=true \
+      --frozen-lockfile \
+      --ignore-scripts \
+      --offline \
+      --prod
+
+    # TODO: Consider using prune again when pnpm_12 is updated to >= v12.15.0.
+    # See: https://github.com/pnpm/pnpm/issues/16999
+    #
+    # # Remove development dependencies to shrink closure size
+    # CI=true pnpm prune --prod --ignore-scripts
+
     mkdir -p $out/bin $out/lib
     cp -r * $out/lib
 
