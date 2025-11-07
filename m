From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.gplaycli: fix build by bypassing protoc
Date: Fri, 07 Nov 2025 02:00:50 +0000
Message-ID: <459332.patch.548ffc54f689@nixpkgs.nixlore.dev>
In-Reply-To: <459332@nixpkgs.nixlore.dev>
References: <459332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459332/commits/548ffc54f689e39ac5ea2f39dff69dd844863fa9
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the python handler for protobufs instead.
---
 pkgs/development/python-modules/gplaycli/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/gplaycli/default.nix b/pkgs/development/python-modules/gplaycli/default.nix
index dca5184749fa..f92cd1411c25 100644
--- a/pkgs/development/python-modules/gplaycli/default.nix
+++ b/pkgs/development/python-modules/gplaycli/default.nix
@@ -35,6 +35,11 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  # the expected protoc is too old, so fall back to the pure python implementation
+  preBuild = ''
+    export PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION=python
+  '';
+
   dependencies = [
     args
     clint
