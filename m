From: "Maxime Brunet" <max@brnt.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioquic: fix build in Darwin sandbox
Date: Sun, 23 Aug 2026 03:26:42 +0000
Message-ID: <555602.patch.57cea6b70b43@nixpkgs.nixlore.dev>
In-Reply-To: <555602@nixpkgs.nixlore.dev>
References: <555602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555602/commits/57cea6b70b438ef51bbed55fab4ab512e3e7fbe5
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioquic/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/aioquic/default.nix b/pkgs/development/python-modules/aioquic/default.nix
index 786f1a104e84..ce7d3959d24c 100644
--- a/pkgs/development/python-modules/aioquic/default.nix
+++ b/pkgs/development/python-modules/aioquic/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   certifi,
   cryptography,
@@ -36,6 +37,11 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # QUIC needs UDP/multicast not available in sandbox.
+    "test_connect_and_serve_ipv4"
+  ];
+
   pythonImportsCheck = [ "aioquic" ];
 
   __darwinAllowLocalNetworking = true;
