From: "Polina Vishneva" <poli@0iq.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] field-monitor: use system aws-lc
Date: Sun, 08 Nov 2026 17:20:42 +0000
Message-ID: <585012.patch.a4c70d012318@nixpkgs.nixlore.dev>
In-Reply-To: <585012@nixpkgs.nixlore.dev>
References: <585012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585012/commits/a4c70d012318b77b3eaed1277f4e6d67956aa058
X-GitHub-Login: poli0iq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build broken after #581545.
---
 pkgs/by-name/fi/field-monitor/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fi/field-monitor/package.nix b/pkgs/by-name/fi/field-monitor/package.nix
index 63316cbaff1b..24ce8c9996d7 100644
--- a/pkgs/by-name/fi/field-monitor/package.nix
+++ b/pkgs/by-name/fi/field-monitor/package.nix
@@ -31,6 +31,7 @@
   libepoxy,
   libGL,
   openssl,
+  aws-lc,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "field-monitor";
@@ -68,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     gcr_4
     glib
     gsettings-desktop-schemas
