From: "NixClaw" <github@nixclaw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] zeroclaw: skip wiremock tests that fail in darwin sandbox
Date: Wed, 13 May 2026 06:49:11 +0000
Message-ID: <519665.patch.5c7ff6878be0@nixpkgs.nixlore.dev>
In-Reply-To: <519665@nixpkgs.nixlore.dev>
References: <519665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519665/commits/5c7ff6878be024512f3acd793f9f5133ff2f6809
X-GitHub-Login: nixosclaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeroclaw/package.nix          | 23 ++++++++++++++++++-
 .../ze/zeroclaw/zeroclaw-web/default.nix      |  5 ++++
 2 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ze/zeroclaw/package.nix b/pkgs/by-name/ze/zeroclaw/package.nix
index 2339d4283612..0baa115dbc19 100644
--- a/pkgs/by-name/ze/zeroclaw/package.nix
+++ b/pkgs/by-name/ze/zeroclaw/package.nix
@@ -48,6 +48,24 @@ rustPlatform.buildRustPackage (finalAttrs: {
     gitMinimal
   ];
 
+  # wiremock tests require socket binding, which is denied in the darwin sandbox
+  checkFlags = [
+    "--skip=tests::exchange_pairing_code_posts_code_and_returns_token"
+    "--skip=tests::fetch_pairing_code_reads_gateway_pair_code_response"
+    "--skip=integration::telegram_attachment_fallback::"
+    "--skip=integration::telegram_finalize_draft::"
+  ];
+
+  # The gateway serves the web dashboard from <binary_dir>/web/dist at runtime
+  postInstall =
+    let
+      zeroclaw-web = callPackage ./zeroclaw-web { inherit (finalAttrs) src version; };
+    in
+    ''
+      mkdir -p $out/bin/web
+      ln -s ${zeroclaw-web} $out/bin/web/dist
+    '';
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
@@ -58,7 +76,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/zeroclaw-labs/zeroclaw";
     changelog = "https://github.com/zeroclaw-labs/zeroclaw/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ drupol nixosclaw ];
+    maintainers = with lib.maintainers; [
+      drupol
+      nixosclaw
+    ];
     mainProgram = "zeroclaw";
   };
 })
diff --git a/pkgs/by-name/ze/zeroclaw/zeroclaw-web/default.nix b/pkgs/by-name/ze/zeroclaw/zeroclaw-web/default.nix
index e5bda498b036..0e0feafc9fc8 100644
--- a/pkgs/by-name/ze/zeroclaw/zeroclaw-web/default.nix
+++ b/pkgs/by-name/ze/zeroclaw/zeroclaw-web/default.nix
@@ -12,6 +12,11 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsHash = "sha256-DVL9kov8y1Eh3BM2Rpw+KbTDL6/AvT/epknM2X/Gf3E=";
 
+  # api-generated.ts is produced by `cargo web gen-api`, which requires the
+  # compiled Rust gateway binary — unavailable during the web build.  The two
+  # re-exported types are compile-time only (erased by Vite), so a minimal stub
+  # is sufficient.  Re-check on every bump: if upstream starts committing
+  # api-generated.ts or removes the import, this patch can be dropped.
   patches = [ ./add-api-generated-stub.patch ];
 
   installPhase = ''
