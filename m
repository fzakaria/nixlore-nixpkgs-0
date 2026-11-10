From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] python3Packages.gower: fix updateScript, src is a pinned rev
Date: Tue, 10 Nov 2026 03:33:47 +0000
Message-ID: <585891.patch.6ad719c92695@nixpkgs.nixlore.dev>
In-Reply-To: <585891@nixpkgs.nixlore.dev>
References: <585891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585891/commits/6ad719c9269550de9531c87223bbcb175a4c8eb0
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/development/python-modules/gower/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/gower/default.nix b/pkgs/development/python-modules/gower/default.nix
index f161c25406f5..af24a3cfe4a4 100644
--- a/pkgs/development/python-modules/gower/default.nix
+++ b/pkgs/development/python-modules/gower/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  nix-update-script,
   pytestCheckHook,
   setuptools,
   scipy,
@@ -38,6 +39,8 @@ buildPythonPackage {
     pytestCheckHook
   ];
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = {
     description = "Gower's distance calculation in Python";
     homepage = "https://github.com/wwwjk366/gower";
