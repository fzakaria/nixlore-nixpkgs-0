From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.av_13: disable automatic updates
Date: Sun, 23 Nov 2025 21:01:55 +0000
Message-ID: <464378.patch.4d5171136e01@nixpkgs.nixlore.dev>
In-Reply-To: <464378@nixpkgs.nixlore.dev>
References: <464378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464378/commits/4d5171136e01815e7baebc4d4cdbcc0a0943d07c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should stay at version 13.1.0 as that's the last version supported by
Home Assistant and Manim.
---
 pkgs/development/python-modules/av_13/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/av_13/default.nix b/pkgs/development/python-modules/av_13/default.nix
index 333aee52270c..479385a05dba 100644
--- a/pkgs/development/python-modules/av_13/default.nix
+++ b/pkgs/development/python-modules/av_13/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "av";
-  version = "13.1.0";
+  version = "13.1.0"; # nixpkgs-update: no auto update
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -79,6 +79,8 @@ buildPythonPackage rec {
     "av.video"
   ];
 
+  passthru.skipBulkUpdate = true;
+
   meta = {
     changelog = "https://github.com/PyAV-Org/PyAV/blob/${src.tag}/CHANGELOG.rst";
     description = "Pythonic bindings for FFmpeg";
