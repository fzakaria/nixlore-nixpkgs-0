From: "Romain Delhommais" <romain@delhommais.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wealthfolio-server: 3.8.0 -> 3.9.1
Date: Fri, 02 Oct 2026 10:11:43 +0000
Message-ID: <569389.patch.e5d0b8a4a931@nixpkgs.nixlore.dev>
In-Reply-To: <569389@nixpkgs.nixlore.dev>
References: <569389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569389/commits/e5d0b8a4a9312e237bd091cb1b4edc056b43a4a8
X-GitHub-Login: luuumine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Bumps version and hashes
- Adds `pkg-config`, `openssl`, `cacert` to fix the new optional
  database encryption dependencies
- Patches test environment to preserve `SSL_CERT_FILE` injection in the
  sandbox
---
 .../by-name/we/wealthfolio-server/package.nix | 32 ++++++++++++++++---
 1 file changed, 27 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/we/wealthfolio-server/package.nix b/pkgs/by-name/we/wealthfolio-server/package.nix
index a0f94eb7ecab..b2266801dda9 100644
--- a/pkgs/by-name/we/wealthfolio-server/package.nix
+++ b/pkgs/by-name/we/wealthfolio-server/package.nix
@@ -8,6 +8,9 @@
   pnpmConfigHook,
   nodejs,
   makeWrapper,
+  pkg-config,
+  openssl,
+  cacert,
 }:
 
 rustPlatform.buildRustPackage (
@@ -28,7 +31,7 @@ rustPlatform.buildRustPackage (
 
         pnpm = pnpm_10;
         fetcherVersion = 3;
-        hash = "sha256-P7N2Y41W467PxEcg6EGBuEB1s6n7wfQh4Rg2Mv8z8bs=";
+        hash = "sha256-1Oz+A+afc2AxSHKfVzMRAGrQvoYpa5TSTrMQjNiK/kw=";
       };
 
       nativeBuildInputs = [
@@ -54,20 +57,39 @@ rustPlatform.buildRustPackage (
     __structuredAttrs = true;
 
     pname = "wealthfolio-server";
-    version = "3.8.0";
+    version = "3.9.1";
 
     src = fetchFromGitHub {
       owner = "wealthfolio";
       repo = "wealthfolio";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-5CqLHnwBzqA+yf/sQM2ie3xuO+5aM5EDA0bhZ6r1VIM=";
+      hash = "sha256-ozdNgUytQMWzPf7N+8x2boNC/GgxMmzGzAnioGW20VA=";
     };
 
     cargoRoot = ".";
     buildAndTestSubdir = "apps/server";
-    cargoHash = "sha256-PFMmpQhQubMzomvLWMJZrriH9emwEzO/rTFCovzFt6w=";
+    cargoHash = "sha256-skElXNXFcTwPv+rLKY90He8XLZfVrOJ8jYC4kL2vj9c=";
 
-    nativeBuildInputs = [ makeWrapper ];
+    env = {
+      OPENSSL_NO_VENDOR = 1;
+      SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+    };
+
+    nativeBuildInputs = [
+      makeWrapper
+      pkg-config
+    ];
+
+    buildInputs = [ openssl ];
+
+    postPatch = ''
+      # The configuration tests intentionally wipe the environment to simulate a blank slate.
+      # This strips Nix's injected SSL_CERT_FILE. We use sed to patch the test files
+      # so that whenever they clear the environment, they immediately re-inject the cert path.
+      find apps/server/tests -type f -name "*.rs" -exec sed -i \
+        -e 's/\.env_clear()/.env_clear().env("SSL_CERT_FILE", std::env::var("SSL_CERT_FILE").unwrap_or_default())/g' \
+        {} +
+    '';
 
     postInstall = ''
       mkdir -p $out/share/wealthfolio/dist
