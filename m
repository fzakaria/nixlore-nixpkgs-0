From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tautulli: use cacert bundle instead of vendored CA bundle
Date: Fri, 23 Oct 2026 00:30:25 +0000
Message-ID: <577581.patch.1f9a06c0cc7a@nixpkgs.nixlore.dev>
In-Reply-To: <577581@nixpkgs.nixlore.dev>
References: <577581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577581/commits/1f9a06c0cc7a8dbfb2a7e6e68683da803ceda836
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ta/tautulli/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ta/tautulli/package.nix b/pkgs/by-name/ta/tautulli/package.nix
index e6528cca2d5d..9c8f951698a8 100644
--- a/pkgs/by-name/ta/tautulli/package.nix
+++ b/pkgs/by-name/ta/tautulli/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  cacert,
   fetchFromGitHub,
   python3Packages,
   makeWrapper,
@@ -48,6 +49,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     runHook postInstall
   '';
 
+  postFixup = ''
+    rm $out/libexec/tautulli/lib/certifi/cacert.pem
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/libexec/tautulli/lib/certifi/cacert.pem
+  '';
+
   checkPhase = ''
     runHook preCheck
 
