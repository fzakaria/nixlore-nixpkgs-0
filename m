From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.usbrelay-py: migrate to pyproject
Date: Wed, 15 Jul 2026 05:05:06 +0000
Message-ID: <542078.patch.51b9dbb26cac@nixpkgs.nixlore.dev>
In-Reply-To: <542078@nixpkgs.nixlore.dev>
References: <542078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542078/commits/51b9dbb26cac1910c1e65d8ec4e4f2047560181f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/usbrelay/python.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/usbrelay/python.nix b/pkgs/os-specific/linux/usbrelay/python.nix
index 95114b0ddb20..376e2bf61bf5 100644
--- a/pkgs/os-specific/linux/usbrelay/python.nix
+++ b/pkgs/os-specific/linux/usbrelay/python.nix
@@ -1,10 +1,16 @@
-{ buildPythonPackage, usbrelay }:
+{
+  buildPythonPackage,
+  setuptools,
+  usbrelay,
+}:
 
 buildPythonPackage {
-  format = "setuptools";
   pname = "usbrelay_py";
+  pyproject = true;
   inherit (usbrelay) version src;
 
+  build-system = [ setuptools ];
+
   preConfigure = ''
     cd usbrelay_py
   '';
