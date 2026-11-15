From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.weconnect-mqtt: relax paho-mqtt
Date: Sun, 15 Nov 2026 11:56:42 +0000
Message-ID: <588566.patch.6fcecc148d11@nixpkgs.nixlore.dev>
In-Reply-To: <588566@nixpkgs.nixlore.dev>
References: <588566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588566/commits/6fcecc148d112f7b6793911150a0afe039d7a00d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/weconnect-mqtt/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/weconnect-mqtt/default.nix b/pkgs/development/python-modules/weconnect-mqtt/default.nix
index 9e6dac8f9a11..2a482e76f8cc 100644
--- a/pkgs/development/python-modules/weconnect-mqtt/default.nix
+++ b/pkgs/development/python-modules/weconnect-mqtt/default.nix
@@ -31,7 +31,10 @@ buildPythonPackage (finalAttrs: {
       --replace-fail "required_plugins = pytest-cov" ""
   '';
 
-  pythonRelaxDeps = [ "python-dateutil" ];
+  pythonRelaxDeps = [
+    "paho-mqtt"
+    "python-dateutil"
+  ];
 
   build-system = [ setuptools ];
 
