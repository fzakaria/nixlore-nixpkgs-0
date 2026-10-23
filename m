From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazarr: use cacert bundle instead of vendored CA bundle
Date: Fri, 23 Oct 2026 00:32:53 +0000
Message-ID: <577583.patch.9d9ab6b9b3d9@nixpkgs.nixlore.dev>
In-Reply-To: <577583@nixpkgs.nixlore.dev>
References: <577583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577583/commits/9d9ab6b9b3d9610e55702f4874c8bb568e10a28f
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ba/bazarr/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ba/bazarr/package.nix b/pkgs/by-name/ba/bazarr/package.nix
index fc109ebf8334..780e68e732ce 100644
--- a/pkgs/by-name/ba/bazarr/package.nix
+++ b/pkgs/by-name/ba/bazarr/package.nix
@@ -1,5 +1,6 @@
 {
   buildNpmPackage,
+  cacert,
   dart-sass,
   fetchFromGitHub,
   ffmpeg,
@@ -67,6 +68,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     runHook postInstall
   '';
 
+  postFixup = ''
+    rm $out/lib/bazarr/libs/certifi/cacert.pem
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/lib/bazarr/libs/certifi/cacert.pem
+  '';
+
   passthru = {
     frontend = buildNpmPackage {
       inherit (finalAttrs) src version;
