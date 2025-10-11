From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.shiny: add updateScript
Date: Sat, 11 Oct 2025 17:57:50 +0000
Message-ID: <451078.patch.fe656f6ddcf8@nixpkgs.nixlore.dev>
In-Reply-To: <451078@nixpkgs.nixlore.dev>
References: <451078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451078/commits/fe656f6ddcf8dc8186822d64a48a15286013d762
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shiny/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/shiny/default.nix b/pkgs/development/python-modules/shiny/default.nix
index e8624fe25831..561ee8039b88 100644
--- a/pkgs/development/python-modules/shiny/default.nix
+++ b/pkgs/development/python-modules/shiny/default.nix
@@ -43,6 +43,7 @@
   pytest-timeout,
   pytest-xdist,
   pytestCheckHook,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -121,6 +122,8 @@ buildPythonPackage rec {
 
   __darwinAllowLocalNetworking = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Build fast, beautiful web applications in Python";
     homepage = "https://shiny.posit.co/py";
