From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] folo: add nix-update-script
Date: Tue, 30 Jun 2026 06:51:49 +0000
Message-ID: <536906.patch.f3dafc0ad9cc@nixpkgs.nixlore.dev>
In-Reply-To: <536906@nixpkgs.nixlore.dev>
References: <536906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536906/commits/f3dafc0ad9cc2797b6248e9a018a57afadc416bd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ba94a714ea2c71501bd47e876191613a166011d0)
---
 pkgs/by-name/fo/folo/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/fo/folo/package.nix b/pkgs/by-name/fo/folo/package.nix
index c48cb706ac23..811774cfc4a0 100644
--- a/pkgs/by-name/fo/folo/package.nix
+++ b/pkgs/by-name/fo/folo/package.nix
@@ -1,6 +1,7 @@
 {
   electron,
   fetchFromGitHub,
+  nix-update-script,
   imagemagick,
   lib,
   makeDesktopItem,
@@ -120,6 +121,13 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^desktop/v([0-9]+\\.[0-9]+\\.[0-9]+)$"
+    ];
+  };
+
   meta = {
     description = "Next generation information browser";
     homepage = "https://github.com/RSSNext/Folo";
