From: "Ali Heydari" <aliheidary1381@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antigravity-acp: fix SSL cert
Date: Wed, 16 Sep 2026 14:07:26 +0000
Message-ID: <563911.patch.bfb00e5a41e2@nixpkgs.nixlore.dev>
In-Reply-To: <563911@nixpkgs.nixlore.dev>
References: <563911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563911/commits/bfb00e5a41e2e57ab02a33845c0e4621d4345865
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigravity-acp/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/antigravity-acp/package.nix b/pkgs/by-name/an/antigravity-acp/package.nix
index cb2c79affc3f..344019d271ca 100644
--- a/pkgs/by-name/an/antigravity-acp/package.nix
+++ b/pkgs/by-name/an/antigravity-acp/package.nix
@@ -4,6 +4,8 @@
   fetchurl,
   unzip,
   autoPatchelfHook,
+  makeBinaryWrapper,
+  cacert,
 }:
 let
   sources = {
@@ -35,6 +37,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     unzip
+    makeBinaryWrapper
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     autoPatchelfHook
@@ -53,11 +56,16 @@ stdenv.mkDerivation {
     install -m755 agy_acp_server.par $out/bin/agy_acp_server.par
     install -m555 localharness_external $out/bin/localharness_external
 
-    ln -s $out/bin/agy_acp_server.par $out/bin/agy_acp_server
+    ln -s agy_acp_server.par $out/bin/agy_acp_server
 
     runHook postInstall
   '';
 
+  postFixup = ''
+    wrapProgram $out/bin/agy_acp_server.par \
+      --set-default SSL_CERT_FILE "${cacert}/etc/ssl/certs/ca-bundle.crt"
+  '';
+
   meta = {
     description = "Google's AI coding agent. Official ACP server powered by Antigravity";
     homepage = "https://antigravity.google/docs/ide/extensions";
