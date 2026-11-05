From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.usbrelay-py: use Python subproject version
Date: Thu, 05 Nov 2026 14:18:49 +0000
Message-ID: <583631.patch.dcb0b96d1d3a@nixpkgs.nixlore.dev>
In-Reply-To: <583631@nixpkgs.nixlore.dev>
References: <583631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583631/commits/dcb0b96d1d3a8be36eb81ac6d63dfa9571ec2366
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Python package shares sources with the C library and CLI but declares a different version in setup.py.

Assisted-by: Pi (gpt-6.1-sol)
---
 pkgs/os-specific/linux/usbrelay/python.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/usbrelay/python.nix b/pkgs/os-specific/linux/usbrelay/python.nix
index 376e2bf61bf5..cdc7392bb383 100644
--- a/pkgs/os-specific/linux/usbrelay/python.nix
+++ b/pkgs/os-specific/linux/usbrelay/python.nix
@@ -6,8 +6,9 @@
 
 buildPythonPackage {
   pname = "usbrelay_py";
+  version = "1.1";
   pyproject = true;
-  inherit (usbrelay) version src;
+  inherit (usbrelay) src;
 
   build-system = [ setuptools ];
 
@@ -19,5 +20,7 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "usbrelay_py" ];
 
+  passthru.updateScript = null;
+
   inherit (usbrelay) meta;
 }
