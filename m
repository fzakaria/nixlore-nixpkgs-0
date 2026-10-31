From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytikz-allefeld: unbreak with dontCheckPythonMetadata
Date: Sat, 31 Oct 2026 20:50:30 +0000
Message-ID: <581534.patch.99a3a47bb165@nixpkgs.nixlore.dev>
In-Reply-To: <581534@nixpkgs.nixlore.dev>
References: <581534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581534/commits/99a3a47bb165fc5514731e56ecff26edeafc20ca
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the first legitimate case i've seen
---
 pkgs/development/python-modules/pytikz-allefeld/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pytikz-allefeld/default.nix b/pkgs/development/python-modules/pytikz-allefeld/default.nix
index c6b193d3e786..75c01a6e68f3 100644
--- a/pkgs/development/python-modules/pytikz-allefeld/default.nix
+++ b/pkgs/development/python-modules/pytikz-allefeld/default.nix
@@ -31,6 +31,9 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "tikz" ];
 
+  # https://github.com/allefeld/pytikz/issues/12
+  dontCheckPythonMetadata = true;
+
   nativeCheckInputs = [ texliveSmall ];
   checkPhase = ''
     runHook preCheck
