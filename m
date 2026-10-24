From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autopsy: use cacert bundle instead of vendored CA bundles
Date: Sat, 24 Oct 2026 23:40:47 +0000
Message-ID: <578569.patch.d7ce5da825d9@nixpkgs.nixlore.dev>
In-Reply-To: <578569@nixpkgs.nixlore.dev>
References: <578569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578569/commits/d7ce5da825d959174b02613fd706cd0f171ac090
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5) with patchix
---
 pkgs/by-name/au/autopsy/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/au/autopsy/package.nix b/pkgs/by-name/au/autopsy/package.nix
index b18e272728f3..7be99484321c 100644
--- a/pkgs/by-name/au/autopsy/package.nix
+++ b/pkgs/by-name/au/autopsy/package.nix
@@ -3,6 +3,7 @@
   lib,
   makeWrapper,
   fetchzip,
+  cacert,
   testdisk,
   imagemagick,
   jdk,
@@ -62,6 +63,15 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  postInstall = ''
+    for f in \
+      $out/autopsy/plaso/plaso-20180818-amd64/certifi/cacert.pem \
+      $out/autopsy/gstreamer/1.0/x86_64/etc/ssl/certs/ca-certificates.crt; do
+      rm $f
+      ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $f
+    done
+  '';
+
   meta = {
     description = "Graphical interface to The Sleuth Kit and other open source digital forensics tools";
     homepage = "https://www.sleuthkit.org/autopsy";
