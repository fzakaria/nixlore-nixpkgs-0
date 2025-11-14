From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.langchain: fix build
Date: Fri, 14 Nov 2025 09:29:13 +0000
Message-ID: <461518.patch.85857bfbc201@nixpkgs.nixlore.dev>
In-Reply-To: <461518@nixpkgs.nixlore.dev>
References: <461518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461518/commits/85857bfbc201ecdbdd7b7befa7560ad13acaab00
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shell tool defaults to `/bin/bash`.
---
 pkgs/development/python-modules/langchain/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
index 77e77ce0e5e7..47e9dbbf61d7 100644
--- a/pkgs/development/python-modules/langchain/default.nix
+++ b/pkgs/development/python-modules/langchain/default.nix
@@ -21,6 +21,9 @@
   sqlalchemy,
   tenacity,
 
+  # runtime
+  runtimeShell,
+
   # tests
   blockbuster,
   freezegun,
@@ -54,6 +57,11 @@ buildPythonPackage rec {
 
   sourceRoot = "${src.name}/libs/langchain_v1";
 
+  postPatch = ''
+    substituteInPlace langchain/agents/middleware/shell_tool.py \
+      --replace-fail '"/bin/bash"' '"${runtimeShell}"'
+  '';
+
   build-system = [ hatchling ];
 
   pythonRelaxDeps = [
