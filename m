From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qrtr: 0-unstable-2025-03-01 -> 1.2
Date: Sun, 26 Jul 2026 14:13:09 +0000
Message-ID: <545962.patch.4c7fe7e3ca74@nixpkgs.nixlore.dev>
In-Reply-To: <545962@nixpkgs.nixlore.dev>
References: <545962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545962/commits/4c7fe7e3ca7432578fb992ad58dcb076a80ed287
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qr/qrtr/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qr/qrtr/package.nix b/pkgs/by-name/qr/qrtr/package.nix
index 355b8ce4fbc8..240dde537cdf 100644
--- a/pkgs/by-name/qr/qrtr/package.nix
+++ b/pkgs/by-name/qr/qrtr/package.nix
@@ -3,21 +3,21 @@
   lib,
   fetchFromGitHub,
   meson,
-  cmake,
   pkg-config,
   systemd,
   ninja,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qrtr";
-  version = "0-unstable-2025-03-01";
+  version = "1.2";
 
   src = fetchFromGitHub {
     owner = "linux-msm";
     repo = "qrtr";
-    rev = "5923eea97377f4a3ed9121b358fd919e3659db7b";
-    hash = "sha256-iHjF/2SQsvB/qC/UykNITH/apcYSVD+n4xA0S/rIfnM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-plVPR3BKtMLSVgTK8TPFbt5vuo9ZovEGz6qJzUZ33G4=";
   };
 
   nativeBuildInputs = [
@@ -30,6 +30,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   installFlags = [ "prefix=$(out)" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     maintainers = with lib.maintainers; [ matthewcroughan ];
     description = "QMI IDL compiler";
