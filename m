From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tautulli: use cacert bundle instead of vendored CA bundle
Date: Thu, 12 Nov 2026 05:27:05 +0000
Message-ID: <587028.patch.7f2e96ab7f08@nixpkgs.nixlore.dev>
In-Reply-To: <587028@nixpkgs.nixlore.dev>
References: <587028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587028/commits/7f2e96ab7f08010fb0fe9dda3c862be1441afef8
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 1f9a06c0cc7a8dbfb2a7e6e68683da803ceda836)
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
 
