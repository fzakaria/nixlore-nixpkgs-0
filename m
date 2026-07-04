From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] python3Packages.zigpy-xbee: disable tests
Date: Sat, 04 Jul 2026 22:50:23 +0000
Message-ID: <538525.patch.59e83d0157ab@nixpkgs.nixlore.dev>
In-Reply-To: <538525@nixpkgs.nixlore.dev>
References: <538525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538525/commits/59e83d0157ab2021768a284f98ec116b3f548b96
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now until the linekd PR is merged and released.
---
 pkgs/development/python-modules/zigpy-xbee/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/zigpy-xbee/default.nix b/pkgs/development/python-modules/zigpy-xbee/default.nix
index 661d641efc75..d58a27f82ded 100644
--- a/pkgs/development/python-modules/zigpy-xbee/default.nix
+++ b/pkgs/development/python-modules/zigpy-xbee/default.nix
@@ -37,6 +37,10 @@ buildPythonPackage rec {
     zigpy
   ];
 
+  # lacking zigpy 2.0 compat
+  # https://github.com/zigpy/zigpy-xbee/pull/179
+  doCheck = false;
+
   nativeCheckInputs = [
     pytest-asyncio
     pytestCheckHook
