From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] asn1editor: add wrapGAppsHook3 to fix file dialog crash
Date: Thu, 05 Mar 2026 23:37:54 +0000
Message-ID: <497020.patch.f1a430866174@nixpkgs.nixlore.dev>
In-Reply-To: <497020@nixpkgs.nixlore.dev>
References: <497020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497020/commits/f1a430866174dabd90fc80ceea5ff2623b90eb70
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without wrapGAppsHook3 the application terminates like this when
navigating to "File -> Open ASN.1 specification":

  (asn1editor:1178773): GLib-GIO-ERROR **: 14:08:42.730: Settings schema 'org.gtk.Settings.FileChooser' is not installed
  Trace/breakpoint trap      (core dumped) ./result/bin/asn1editor

(cherry picked from commit d6ffa189a30412cd74f65a97385da8c23a34e0e7)
---
 pkgs/by-name/as/asn1editor/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/as/asn1editor/package.nix b/pkgs/by-name/as/asn1editor/package.nix
index 83589dfbea42..1b4ca7c46177 100644
--- a/pkgs/by-name/as/asn1editor/package.nix
+++ b/pkgs/by-name/as/asn1editor/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3,
   fetchFromGitHub,
+  wrapGAppsHook3,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -18,6 +19,7 @@ python3.pkgs.buildPythonApplication rec {
 
   build-system = with python3.pkgs; [
     setuptools
+    wrapGAppsHook3
   ];
 
   dependencies = with python3.pkgs; [
