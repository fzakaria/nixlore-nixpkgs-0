From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.netbox-plugin-prometheus-sd: 1.2.0 -> 1.3.0
Date: Wed, 08 Apr 2026 10:51:18 +0000
Message-ID: <507856.patch.ce05a72d3b81@nixpkgs.nixlore.dev>
In-Reply-To: <507856@nixpkgs.nixlore.dev>
References: <507856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507856/commits/ce05a72d3b81558bde2b4ca897c15fc6ef70ca8e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/FlxPeters/netbox-plugin-prometheus-sd/releases/tag/v1.3.0
---
 .../python-modules/netbox-plugin-prometheus-sd/default.nix  | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix b/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix
index 61150d906859..fe69526e3124 100644
--- a/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix
+++ b/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix
@@ -10,19 +10,17 @@
 
 buildPythonPackage rec {
   pname = "netbox-plugin-prometheus-sd";
-  version = "1.2.0";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "FlxPeters";
     repo = "netbox-plugin-prometheus-sd";
     tag = "v${version}";
-    hash = "sha256-L5kJnaY9gKpsWAgwkjVRQQauL2qViinqk7rHLXTVzT4=";
+    hash = "sha256-2SVfWkw6/AkDihWp9chU8rTqLiSn9ax4uLaK1xydfGM=";
   };
 
   postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'version = "0.0.0"' 'version = "${version}"'
     substituteInPlace netbox_prometheus_sd/__init__.py \
       --replace-fail "from extras.plugins import PluginConfig" "from netbox.plugins import PluginConfig"
   '';
