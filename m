From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.scancode-toolkit: add patch for pluggy 1.4
Date: Thu, 12 Nov 2026 11:11:41 +0000
Message-ID: <587135.patch.6e2c4963e276@nixpkgs.nixlore.dev>
In-Reply-To: <587135@nixpkgs.nixlore.dev>
References: <587135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587135/commits/6e2c4963e27693536a0e8b2ad3f4c7fced7d20aa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...cs-call-incompatible-with-pluggy-1.4.patch | 22 +++++++++++++++++++
 .../scancode-toolkit/default.nix              |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/scancode-toolkit/0001-remove-add_hookspecs-call-incompatible-with-pluggy-1.4.patch

diff --git a/pkgs/development/python-modules/scancode-toolkit/0001-remove-add_hookspecs-call-incompatible-with-pluggy-1.4.patch b/pkgs/development/python-modules/scancode-toolkit/0001-remove-add_hookspecs-call-incompatible-with-pluggy-1.4.patch
new file mode 100644
index 000000000000..a1bb76dea39e
--- /dev/null
+++ b/pkgs/development/python-modules/scancode-toolkit/0001-remove-add_hookspecs-call-incompatible-with-pluggy-1.4.patch
@@ -0,0 +1,22 @@
+From: Fabian Affolter <fabian.affolter@gmail.com>
+Date: Thu, 12 Nov 2026 00:00:00 +0000
+Subject: [PATCH] Remove add_hookspecs call incompatible with pluggy >= 1.4
+
+pluggy 1.4 introduced a ValueError when add_hookspecs finds no hook
+specifications in the given module or class. The AdditionalLicensePluginManager
+decorates the plugin base class (not individual methods) with HookspecMarker,
+which pluggy no longer recognises, causing the import to fail.
+
+The plugincode upstream SimplePluginManager (which this class mirrors) never
+called add_hookspecs, so removing this call restores parity with that design.
+
+--- a/src/licensedcode/additional_license_location_provider.py
++++ b/src/licensedcode/additional_license_location_provider.py
+@@ -77,7 +77,6 @@ class AdditionalLicensePluginManager(object):
+         self.manager = PluggyPluginManager(project_name=project_name)
+         self.entrypoint = entrypoint
+         self.plugin_base_class = plugin_base_class
+-        self.manager.add_hookspecs(sys.modules[project_name])
+
+         # set to True once this manager is initialized by running its setup()
+         self.initialized = False
diff --git a/pkgs/development/python-modules/scancode-toolkit/default.nix b/pkgs/development/python-modules/scancode-toolkit/default.nix
index d3e0beedcd65..02f21fe77249 100644
--- a/pkgs/development/python-modules/scancode-toolkit/default.nix
+++ b/pkgs/development/python-modules/scancode-toolkit/default.nix
@@ -70,6 +70,8 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-WXAZCk0aRmKb1UU1ud95mZFHAMC9U+gDRd9w7TZTVSA=";
   };
 
+  patches = [ ./0001-remove-add_hookspecs-call-incompatible-with-pluggy-1.4.patch ];
+
   dontConfigure = true;
 
   build-system = [ setuptools ];
