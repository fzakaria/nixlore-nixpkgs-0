From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/53] python314Packages.universal-silabs-flasher: disable timing sensitive test
Date: Wed, 04 Mar 2026 01:57:23 +0000
Message-ID: <496442.patch.2ec864a0012d@nixpkgs.nixlore.dev>
In-Reply-To: <496442@nixpkgs.nixlore.dev>
References: <496442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496442/commits/2ec864a0012dad20ab4fbf14f29a680ca189e4b3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/universal-silabs-flasher/default.nix      | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/universal-silabs-flasher/default.nix b/pkgs/development/python-modules/universal-silabs-flasher/default.nix
index 27c60f8db34e..c415b0d11680 100644
--- a/pkgs/development/python-modules/universal-silabs-flasher/default.nix
+++ b/pkgs/development/python-modules/universal-silabs-flasher/default.nix
@@ -62,6 +62,11 @@ buildPythonPackage rec {
     pytest-timeout
   ];
 
+  disabledTests = [
+    # timing sensitive
+    "test_xmodem_happy_path"
+  ];
+
   pythonImportsCheck = [ "universal_silabs_flasher" ];
 
   meta = {
