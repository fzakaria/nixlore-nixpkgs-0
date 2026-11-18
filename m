From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libreoffice-still: mark as vulnerable
Date: Wed, 18 Nov 2026 09:05:22 +0000
Message-ID: <589828.patch.ec6d9ad9daa7@nixpkgs.nixlore.dev>
In-Reply-To: <589828@nixpkgs.nixlore.dev>
References: <589828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589828/commits/ec6d9ad9daa745d82a8180f4dbf3dd0b855efa87
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/libreoffice/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index 74eeadee0ef3..b8781629664f 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -877,6 +877,11 @@ stdenv.mkDerivation (finalAttrs: {
   requiredSystemFeatures = [ "big-parallel" ];
 
   meta = {
+    knownVulnerabilites = lib.optionals (lib.versionOlder version "26.8") [
+      "LibreOffice 26.2 reached its end of life in June 2026."
+      "CVE-2026-104692"
+      "CVE-2026-104007"
+    ];
     changelog = "https://wiki.documentfoundation.org/ReleaseNotes/${lib.versions.majorMinor version}";
     description = "Comprehensive, professional-quality productivity suite, a variant of openoffice.org";
     homepage = "https://libreoffice.org/";
