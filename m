From: "NixClaw" <github@nixclaw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] zeroclaw: 0.5.1 -> 0.7.5
Date: Wed, 13 May 2026 06:49:08 +0000
Message-ID: <519665.patch.ae5f64c4c974@nixpkgs.nixlore.dev>
In-Reply-To: <519665@nixpkgs.nixlore.dev>
References: <519665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519665/commits/ae5f64c4c974389cc02c7c1c21ab65b45bfa8516
X-GitHub-Login: nixosclaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeroclaw/package.nix              | 12 +++---------
 pkgs/by-name/ze/zeroclaw/zeroclaw-web/default.nix | 14 +++++++++++++-
 2 files changed, 16 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ze/zeroclaw/package.nix b/pkgs/by-name/ze/zeroclaw/package.nix
index 2c7180130586..244b833860bf 100644
--- a/pkgs/by-name/ze/zeroclaw/package.nix
+++ b/pkgs/by-name/ze/zeroclaw/package.nix
@@ -14,13 +14,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zeroclaw";
-  version = "0.5.1";
+  version = "0.7.5";
 
   src = fetchFromGitHub {
     owner = "zeroclaw-labs";
     repo = "zeroclaw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5P+TjAf7i0oUxBCyBtagrmIHPXW2iZ6620PNxVYYjlQ=";
+    hash = "sha256-hVHfsBw3u0CLWAbmizLA9ZrB+3B0qBIrSUuzsyChwW0=";
   };
 
   postPatch =
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       ln -s ${zeroclaw-web} web/dist
     '';
 
-  cargoHash = "sha256-tpgeRLWyye43fuzw2MRevQx8YKEbyOnIgLzjg8EzwCg=";
+  cargoHash = "sha256-6MGIJsaqRp3k/ysjdu6BE2iM2sehERQR+QoSqiThSpg=";
 
   nativeBuildInputs = [
     pkg-config
@@ -48,12 +48,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     gitMinimal
   ];
 
-  checkFlags = [
-    "--skip=memory::lucid::tests::failure_cooldown_avoids_repeated_lucid_calls"
-    "--skip=memory::lucid::tests::recall_handles_lucid_cold_start_delay_within_timeout"
-    "--skip=memory::lucid::tests::recall_merges_lucid_and_local_results"
-  ];
-
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
diff --git a/pkgs/by-name/ze/zeroclaw/zeroclaw-web/default.nix b/pkgs/by-name/ze/zeroclaw/zeroclaw-web/default.nix
index 559460b0974c..a35f6a0c129e 100644
--- a/pkgs/by-name/ze/zeroclaw/zeroclaw-web/default.nix
+++ b/pkgs/by-name/ze/zeroclaw/zeroclaw-web/default.nix
@@ -10,7 +10,19 @@ buildNpmPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/web";
 
-  npmDepsHash = "sha256-4+raDJ7+w+RpdeZs2PJL10IWzfoT5B3EpOxsLUnlrRc=";
+  npmDepsHash = "sha256-DVL9kov8y1Eh3BM2Rpw+KbTDL6/AvT/epknM2X/Gf3E=";
+
+  # api-generated.ts is normally produced by `cargo web gen-api` which runs
+  # the Rust gateway binary to emit an OpenAPI spec and pipes it through
+  # openapi-typescript. Since we can't run the gateway during the web build,
+  # provide a minimal stub — the re-exported types are compile-time only and
+  # do not affect the runtime bundle.
+  preBuild = ''
+    cat > src/lib/api-generated.ts << 'STUB'
+    export type paths = Record<string, never>;
+    export type components = Record<string, never>;
+    STUB
+  '';
 
   installPhase = ''
     runHook preInstall
