From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.simpful: set MPLBACKEND=Agg, unbreak on darwin
Date: Tue, 01 Dec 2026 08:58:19 +0000
Message-ID: <596021.patch.4ba1bc4f6f4c@nixpkgs.nixlore.dev>
In-Reply-To: <596021@nixpkgs.nixlore.dev>
References: <596021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596021/commits/4ba1bc4f6f4cf025bee689433637014ab866d75c
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/development/python-modules/simpful/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/simpful/default.nix b/pkgs/development/python-modules/simpful/default.nix
index 2891c51f370d..98145b1976e7 100644
--- a/pkgs/development/python-modules/simpful/default.nix
+++ b/pkgs/development/python-modules/simpful/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   matplotlib,
@@ -44,6 +43,9 @@ buildPythonPackage rec {
   ]
   ++ lib.concatAttrValues optional-dependencies;
 
+  # Avoid probing GUI backends in headless sandbox
+  env.MPLBACKEND = "Agg";
+
   pythonImportsCheck = [ "simpful" ];
 
   meta = {
@@ -52,6 +54,5 @@ buildPythonPackage rec {
     changelog = "https://github.com/aresio/simpful/releases/tag/${version}";
     license = lib.licenses.lgpl3Only;
     maintainers = with lib.maintainers; [ fab ];
-    broken = stdenv.hostPlatform.isDarwin;
   };
 }
