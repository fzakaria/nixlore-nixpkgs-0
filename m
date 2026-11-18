From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libreoffice: use fresh variant as default
Date: Wed, 18 Nov 2026 09:05:23 +0000
Message-ID: <589828.patch.5d685cb54fe5@nixpkgs.nixlore.dev>
In-Reply-To: <589828@nixpkgs.nixlore.dev>
References: <589828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589828/commits/5d685cb54fe5e12c65b2540b74276f91dea85720
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/libreoffice/default.nix | 2 +-
 pkgs/top-level/all-packages.nix                  | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index b8781629664f..eef5d03ce22d 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -877,7 +877,7 @@ stdenv.mkDerivation (finalAttrs: {
   requiredSystemFeatures = [ "big-parallel" ];
 
   meta = {
-    knownVulnerabilites = lib.optionals (lib.versionOlder version "26.8") [
+    knownVulnerabilities = lib.optionals (lib.versionOlder version "26.8") [
       "LibreOffice 26.2 reached its end of life in June 2026."
       "CVE-2026-104692"
       "CVE-2026-104007"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 05e13bc70e9a..f45372bf9f97 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9408,10 +9408,10 @@ with pkgs;
 
   libreoffice-bin = callPackage ../applications/office/libreoffice/darwin { };
 
-  libreoffice = hiPrio libreoffice-still;
+  libreoffice = hiPrio libreoffice-fresh;
   libreoffice-unwrapped = libreoffice.unwrapped;
 
-  libreoffice-qt = hiPrio libreoffice-qt-still;
+  libreoffice-qt = hiPrio libreoffice-qt-fresh;
   libreoffice-qt-unwrapped = libreoffice-qt.unwrapped;
 
   libreoffice-qt-fresh = lowPrio (
