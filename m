From: "Dallin Hogenson" <dallin.hogenson@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obscura: report packaged release version in --version
Date: Fri, 31 Jul 2026 17:57:03 +0000
Message-ID: <547852.patch.4931ada351ae@nixpkgs.nixlore.dev>
In-Reply-To: <547852@nixpkgs.nixlore.dev>
References: <547852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547852/commits/4931ada351aeb16732dca6d79271469adc89c335
X-GitHub-Login: dhogenson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obscura/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ob/obscura/package.nix b/pkgs/by-name/ob/obscura/package.nix
index 190e2f654c04..c82f449abe29 100644
--- a/pkgs/by-name/ob/obscura/package.nix
+++ b/pkgs/by-name/ob/obscura/package.nix
@@ -6,6 +6,7 @@
   openssl,
   pkg-config,
   nix-update-script,
+  versionCheckHook,
   _experimental-update-script-combinators,
 }:
 
@@ -41,9 +42,19 @@ rustPlatform.buildRustPackage rec {
   # Basic CLI operations (--help, fetch) don't create an isolate, so work fine.
   doCheck = false;
 
+  # --version doesn't create a V8 isolate, so this runs fine in the sandbox
+  # where the tests (see above) crash.
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   env = {
     OPENSSL_NO_VENDOR = 1;
     RUSTY_V8_ARCHIVE = librusty_v8;
+    # Upstream never bumps the workspace Cargo.toml version per release (still
+    # 0.1.0 at the v0.1.10 tag); obscura-cli/build.rs only reports the git tag
+    # on GitHub Actions and otherwise falls back to CARGO_PKG_VERSION. Pin it
+    # here so `obscura --version` matches the packaged release.
+    OBSCURA_VERSION = version;
   };
 
   passthru = {
