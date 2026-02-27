From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asn1editor: add wrapGAppsHook3 to fix file dialog crash
Date: Fri, 27 Feb 2026 17:55:26 +0000
Message-ID: <494886.patch.d6ffa189a304@nixpkgs.nixlore.dev>
In-Reply-To: <494886@nixpkgs.nixlore.dev>
References: <494886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494886/commits/d6ffa189a30412cd74f65a97385da8c23a34e0e7
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without wrapGAppsHook3 the application terminates like this when
navigating to "File -> Open ASN.1 specification":

  (asn1editor:1178773): GLib-GIO-ERROR **: 14:08:42.730: Settings schema 'org.gtk.Settings.FileChooser' is not installed
  Trace/breakpoint trap      (core dumped) ./result/bin/asn1editor
---
 pkgs/by-name/as/asn1editor/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/as/asn1editor/package.nix b/pkgs/by-name/as/asn1editor/package.nix
index bf0c0f5e27d2..2093ab248826 100644
--- a/pkgs/by-name/as/asn1editor/package.nix
+++ b/pkgs/by-name/as/asn1editor/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3,
   fetchFromGitHub,
+  wrapGAppsHook3,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
@@ -18,6 +19,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   build-system = with python3.pkgs; [
     setuptools
+    wrapGAppsHook3
   ];
 
   dependencies = with python3.pkgs; [
