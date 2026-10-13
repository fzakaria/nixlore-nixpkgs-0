From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.prosemirror: fix build
Date: Tue, 13 Oct 2026 22:31:15 +0000
Message-ID: <573807.patch.bb9525f92972@nixpkgs.nixlore.dev>
In-Reply-To: <573807@nixpkgs.nixlore.dev>
References: <573807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573807/commits/bb9525f92972a72d3553b8359d2ffe924ba7c61c
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

prosemirror requires typing-extensions, which was missing from its
dependencies, so pythonRuntimeDepsCheck failed.

Assisted-by: claude-opus-5-5
---
 pkgs/development/python-modules/prosemirror/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/prosemirror/default.nix b/pkgs/development/python-modules/prosemirror/default.nix
index da6efe02f287..f819da0b5d2a 100644
--- a/pkgs/development/python-modules/prosemirror/default.nix
+++ b/pkgs/development/python-modules/prosemirror/default.nix
@@ -7,6 +7,7 @@
   fetchPypi,
   lxml,
   cssselect,
+  typing-extensions,
 }:
 
 buildPythonPackage rec {
@@ -27,6 +28,7 @@ buildPythonPackage rec {
   dependencies = [
     lxml
     cssselect
+    typing-extensions
   ];
 
   pythonImportsCheck = [ "prosemirror" ];
