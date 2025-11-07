From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.matlink-gpapi: fix build by bypassing protoc
Date: Fri, 07 Nov 2025 02:00:48 +0000
Message-ID: <459332.patch.fa0bb383ade0@nixpkgs.nixlore.dev>
In-Reply-To: <459332@nixpkgs.nixlore.dev>
References: <459332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459332/commits/fa0bb383ade0f53217d2446f679cd1c276460724
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the python handler for protobufs instead.
---
 pkgs/development/python-modules/matlink-gpapi/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/matlink-gpapi/default.nix b/pkgs/development/python-modules/matlink-gpapi/default.nix
index 0502a3e3f9d5..d0492c898364 100644
--- a/pkgs/development/python-modules/matlink-gpapi/default.nix
+++ b/pkgs/development/python-modules/matlink-gpapi/default.nix
@@ -25,6 +25,11 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  # the expected protoc is too old, so fall back to the pure python implementation
+  preBuild = ''
+    export PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION=python
+  '';
+
   dependencies = [
     cryptography
     protobuf
