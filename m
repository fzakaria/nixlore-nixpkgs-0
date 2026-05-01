From: "Notarin Steele" <424c414e4b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.zigpy-xbee: fixed failing build by disabling test_connect
Date: Fri, 01 May 2026 20:47:58 +0000
Message-ID: <515610.patch.f3ac4122cb73@nixpkgs.nixlore.dev>
In-Reply-To: <515610@nixpkgs.nixlore.dev>
References: <515610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515610/commits/f3ac4122cb7386646110140e4940b8b45e8ebdac
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zigpy-xbee/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/zigpy-xbee/default.nix b/pkgs/development/python-modules/zigpy-xbee/default.nix
index 58066991b84e..7ff1921c72b9 100644
--- a/pkgs/development/python-modules/zigpy-xbee/default.nix
+++ b/pkgs/development/python-modules/zigpy-xbee/default.nix
@@ -37,6 +37,10 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTests = [
+    "test_connect" # Attempts to test ioctl
+  ];
+
   meta = {
     changelog = "https://github.com/zigpy/zigpy-xbee/releases/tag/${version}";
     description = "Library which communicates with XBee radios for zigpy";
