From: "Maxime Brunet" <max@brnt.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npm-lockfile-fix: add cacert for Darwin sandbox
Date: Wed, 12 Aug 2026 21:21:36 +0000
Message-ID: <552041.patch.03902513113b@nixpkgs.nixlore.dev>
In-Reply-To: <552041@nixpkgs.nixlore.dev>
References: <552041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552041/commits/03902513113bb004aa348f348e53513d29d4de58
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (DeepSeek V4 Flash 0731)
---
 pkgs/by-name/np/npm-lockfile-fix/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/np/npm-lockfile-fix/package.nix b/pkgs/by-name/np/npm-lockfile-fix/package.nix
index e0a3b430e1b6..1a16aaeb3b1c 100644
--- a/pkgs/by-name/np/npm-lockfile-fix/package.nix
+++ b/pkgs/by-name/np/npm-lockfile-fix/package.nix
@@ -1,8 +1,10 @@
 {
   lib,
+  stdenv,
   python3,
   fetchFromGitHub,
   nix-update-script,
+  cacert,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
@@ -27,6 +29,16 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   doCheck = false; # no tests
 
+  # requests resolves the CA bundle via REQUESTS_CA_BUNDLE before falling back
+  # to NIX_SSL_CERT_FILE, which on Darwin points to a host path that is not
+  # available inside a sandboxed build. Set it explicitly so the package works
+  # whenever it is invoked from a sandboxed environment.
+  makeWrapperArgs = lib.optionals stdenv.hostPlatform.isDarwin [
+    "--set"
+    "REQUESTS_CA_BUNDLE"
+    "${cacert}/etc/ssl/certs/ca-bundle.crt"
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
