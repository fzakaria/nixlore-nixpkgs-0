From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/21] python3Packages.maxcube-api: fix updateScript
Date: Tue, 10 Nov 2026 05:35:17 +0000
Message-ID: <585926.patch.f8a8cc789388@nixpkgs.nixlore.dev>
In-Reply-To: <585926@nixpkgs.nixlore.dev>
References: <585926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585926/commits/f8a8cc7893885232d6d4da42adfe0f0573e80eb7
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/development/python-modules/maxcube-api/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/maxcube-api/default.nix b/pkgs/development/python-modules/maxcube-api/default.nix
index c9e327fe8bb9..3222778f80cb 100644
--- a/pkgs/development/python-modules/maxcube-api/default.nix
+++ b/pkgs/development/python-modules/maxcube-api/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  gitUpdater,
   pytestCheckHook,
 }:
 
@@ -33,6 +34,8 @@ buildPythonPackage rec {
     "maxcube.cube"
   ];
 
+  passthru.updateScript = gitUpdater { rev-prefix = "V"; };
+
   meta = {
     description = "eQ-3/ELV MAX! Cube Python API";
     homepage = "https://github.com/uebelack/python-maxcube-api";
