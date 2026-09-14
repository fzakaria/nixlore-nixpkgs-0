From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] devenv: include proxy in build targets
Date: Mon, 14 Sep 2026 15:39:11 +0000
Message-ID: <563261.patch.6d12b1646076@nixpkgs.nixlore.dev>
In-Reply-To: <563261@nixpkgs.nixlore.dev>
References: <563261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563261/commits/6d12b1646076915aea64c785f6d8364b68b1f89a
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build devenv-proxy alongside devenv and devenv-run-tests, retaining
the existing test package selection. Disable vendored OpenSSL to use
the packaged library.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/de/devenv/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
index 052b0152f6e4..73ba57efa572 100644
--- a/pkgs/by-name/de/devenv/package.nix
+++ b/pkgs/by-name/de/devenv/package.nix
@@ -59,6 +59,7 @@ rustPlatform.buildRustPackage {
   env = {
     RUSTFLAGS = "--cfg tracing_unstable";
     LIBSQLITE3_SYS_USE_PKG_CONFIG = "1";
+    OPENSSL_NO_VENDOR = "1";
     DEVENV_IS_RELEASE = true;
   };
 
@@ -67,6 +68,8 @@ rustPlatform.buildRustPackage {
     "devenv"
     "-p"
     "devenv-run-tests"
+    "-p"
+    "devenv-proxy"
   ];
 
   nativeBuildInputs = [
