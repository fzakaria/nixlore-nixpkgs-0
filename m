From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.llama-parse: relax dependency on llama-cloud-services
Date: Wed, 04 Mar 2026 18:47:02 +0000
Message-ID: <496641.patch.ff9e8ac7513e@nixpkgs.nixlore.dev>
In-Reply-To: <496641@nixpkgs.nixlore.dev>
References: <496641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496641/commits/ff9e8ac7513ea2088ab3b44d2c2774949d68bb4c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This misreads llama-cloud-service's dependency incorrectly in the dependency check.
---
 pkgs/development/python-modules/llama-parse/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/llama-parse/default.nix b/pkgs/development/python-modules/llama-parse/default.nix
index 12e22cde1bb0..365d60aafbe9 100644
--- a/pkgs/development/python-modules/llama-parse/default.nix
+++ b/pkgs/development/python-modules/llama-parse/default.nix
@@ -21,6 +21,9 @@ buildPythonPackage rec {
 
   dependencies = [ llama-cloud-services ];
 
+  # llama-cloud-services fails to read
+  pythonRelaxDeps = [ "llama-cloud-services" ];
+
   pythonImportsCheck = [ "llama_parse" ];
 
   meta = {
