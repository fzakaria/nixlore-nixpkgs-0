From: "Oskar" <115482671+oskarwires@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cocotb-bus: unstable-2025-11-03 -> 0.3.0
Date: Sun, 23 Nov 2025 19:58:47 +0000
Message-ID: <464363.patch.360f3b22997f@nixpkgs.nixlore.dev>
In-Reply-To: <464363@nixpkgs.nixlore.dev>
References: <464363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464363/commits/360f3b22997f65b4e0a5ea12a3020ced73b5e7c8
X-GitHub-Login: oskarwires
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cocotb-bus/default.nix         | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/cocotb-bus/default.nix b/pkgs/development/python-modules/cocotb-bus/default.nix
index c817ebc5a3f2..3009e102a817 100644
--- a/pkgs/development/python-modules/cocotb-bus/default.nix
+++ b/pkgs/development/python-modules/cocotb-bus/default.nix
@@ -1,19 +1,18 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchPypi,
 }:
 
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "cocotb-bus";
-  version = "unstable-2025-11-03";
+  version = "0.3.0";
   format = "setuptools";
 
-  src = fetchFromGitHub {
-    owner = "cocotb";
-    repo = "cocotb-bus";
-    rev = "f72b989bde036e677d5e9ebab3a6a21bdfe43d09";
-    hash = "sha256-4j63kOjBd+iLA2EYqLTM0oKzKksOjH2UqNgDNFvWgYw=";
+  src = fetchPypi {
+    pname = "cocotb_bus";
+    inherit version;
+    sha256 = "sha256-l2KyknP/Bi9SFg5XJ048sQbRTn53ZRXeE3LB1zVGsAU=";
   };
 
   # tests require cocotb, disable for now to avoid circular dependency
