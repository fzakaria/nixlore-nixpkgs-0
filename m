From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudatext: use cacert bundle instead of vendored CA bundle
Date: Sat, 24 Oct 2026 22:30:56 +0000
Message-ID: <578545.patch.751980922810@nixpkgs.nixlore.dev>
In-Reply-To: <578545@nixpkgs.nixlore.dev>
References: <578545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578545/commits/751980922810d8b1655aa86b3aca37a407d855c0
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cu/cudatext/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/cu/cudatext/package.nix b/pkgs/by-name/cu/cudatext/package.nix
index 5cda38bdde48..28034f533e72 100644
--- a/pkgs/by-name/cu/cudatext/package.nix
+++ b/pkgs/by-name/cu/cudatext/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  cacert,
   coreutils,
   lazarus,
   fpc,
@@ -130,6 +131,11 @@ stdenv.mkDerivation (finalAttrs: {
     fi
   '') additionalLexers;
 
+  postFixup = ''
+    rm $out/share/cudatext/py/sys/certifi/cacert.pem
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/share/cudatext/py/sys/certifi/cacert.pem
+  '';
+
   passthru.updateScript = ./update.sh;
 
   meta = {
