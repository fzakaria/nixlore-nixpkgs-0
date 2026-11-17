From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kopuz: fix build with system libraries
Date: Tue, 17 Nov 2026 09:49:25 +0000
Message-ID: <589430.patch.95237725a90f@nixpkgs.nixlore.dev>
In-Reply-To: <589430@nixpkgs.nixlore.dev>
References: <589430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589430/commits/95237725a90f47b1985eea7163933ff287802960
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ko/kopuz/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/ko/kopuz/package.nix b/pkgs/by-name/ko/kopuz/package.nix
index 94076e523df5..fc2eafb665f2 100644
--- a/pkgs/by-name/ko/kopuz/package.nix
+++ b/pkgs/by-name/ko/kopuz/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   rustPlatform,
   pkg-config,
+  aws-lc,
   cmake,
   git,
   openssl,
@@ -13,6 +14,7 @@
   fetchFromGitHub,
   fetchurl,
   libopus,
+  sqlite,
   # Linux only
   wrapGAppsHook3,
   webkitgtk_4_1,
@@ -56,6 +58,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-lu1PaWf02D0dK+IV+fIzIKNr8ORfkSHFnRhnPdXaueI=";
 
+  # sqlx < 0.8.4 opens "sqlite::memory:" without SQLITE_OPEN_URI, so with the
+  # system SQLite every pooled connection gets its own empty database.
+  # https://github.com/launchbadge/sqlx/pull/3289
+  postPatch = ''
+    substituteInPlace $cargoDepsCopy/*/sqlx-sqlite-*/src/connection/establish.rs \
+      --replace-fail 'flags |= SQLITE_OPEN_MEMORY;' 'flags |= SQLITE_OPEN_MEMORY | libsqlite3_sys::SQLITE_OPEN_URI;'
+  '';
+
   env = {
     RUSTY_V8_ARCHIVE = librustyV8;
     SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
@@ -73,7 +83,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     libopus
+    sqlite
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     webkitgtk_4_1
