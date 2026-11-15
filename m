From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-mailman3-exporter: 0.9.1 -> 1.0
Date: Sun, 15 Nov 2026 00:56:51 +0000
Message-ID: <588415.patch.e562c21d8596@nixpkgs.nixlore.dev>
In-Reply-To: <588415@nixpkgs.nixlore.dev>
References: <588415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588415/commits/e562c21d85967485cd5857e9701949973a732588
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rivimey/mailman3_exporter/compare/0.9.1...1.0
---
 .../pr/prometheus-mailman3-exporter/package.nix      | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-mailman3-exporter/package.nix b/pkgs/by-name/pr/prometheus-mailman3-exporter/package.nix
index b15a356c6e37..d1e03367c720 100644
--- a/pkgs/by-name/pr/prometheus-mailman3-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-mailman3-exporter/package.nix
@@ -21,21 +21,16 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "mailman3-exporter";
-  version = "0.9.1";
+  version = "1.0";
 
   src = fetchFromGitHub {
     owner = "rivimey";
     repo = "mailman3_exporter";
     tag = version;
-    hash = "sha256-IupfZ3/MXBYpIyH8kJRc+WYabzSZyIu1WDITKTB5+Zc=";
+    hash = "sha256-XstaM60uLCHmzqESNY9IEe3wuLP0djVokLI4x1oGKUA=";
   };
 
   patches = [
-    # https://github.com/rivimey/mailman3_exporter/pull/3
-    (fetchpatch2 {
-      url = "https://github.com/MarcelCoding/mailman3_exporter/commit/65070106451c6aafe8956387111343e490e34df8.patch?full_index=1";
-      hash = "sha256-2XM0ktLC4+7/PEgeToVR84Gfjx1UKxl/+jo6JGnVZMw=";
-    })
     # https://github.com/rivimey/mailman3_exporter/pull/4
     (fetchpatch2 {
       url = "https://github.com/MarcelCoding/mailman3_exporter/commit/a7850a1e9ce65f91683eef67eb1c6537c2c2eb77.patch?full_index=1";
@@ -54,8 +49,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Mailman3 Exporter for Prometheus";
     homepage = "https://github.com/rivimey/mailman3_exporter";
-    # no license in repo
-    license = lib.licenses.unfree;
+    license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ marcel ];
     mainProgram = "mailman3_exporter";
     platforms = lib.platforms.all;
