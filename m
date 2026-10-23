From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headphones: use cacert bundle instead of vendored CA bundle
Date: Fri, 23 Oct 2026 00:29:54 +0000
Message-ID: <577580.patch.f67de83cb26d@nixpkgs.nixlore.dev>
In-Reply-To: <577580@nixpkgs.nixlore.dev>
References: <577580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577580/commits/f67de83cb26d963b93e8e0ad6b4b7dc511b7a716
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/he/headphones/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/he/headphones/package.nix b/pkgs/by-name/he/headphones/package.nix
index 6e99823d21ec..088fb029feb6 100644
--- a/pkgs/by-name/he/headphones/package.nix
+++ b/pkgs/by-name/he/headphones/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  cacert,
   fetchFromGitHub,
   python3,
   makeWrapper,
@@ -35,6 +36,11 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     runHook postInstall
   '';
 
+  postFixup = ''
+    rm $out/opt/headphones/lib/certifi/cacert.pem
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/opt/headphones/lib/certifi/cacert.pem
+  '';
+
   meta = {
     description = "Automatic music downloader for SABnzbd";
     license = lib.licenses.gpl3Plus;
