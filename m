From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: ignore install method deprecation
Date: Wed, 24 Jun 2026 18:07:49 +0000
Message-ID: <535033.patch.880079db18c9@nixpkgs.nixlore.dev>
In-Reply-To: <535033@nixpkgs.nixlore.dev>
References: <535033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535033/commits/880079db18c96a2f7cd8128b24c16614a0b07727
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d81453d943f6740aaf093fbd87ec5d2796d881ae)
---
 pkgs/servers/home-assistant/default.nix             |  3 +++
 .../patches/nixos-was-never-supported.patch         | 13 +++++++++++++
 pkgs/servers/home-assistant/tests.nix               |  4 ++++
 3 files changed, 20 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/patches/nixos-was-never-supported.patch

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 8934ce242ed0..a829d4c02fe5 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -316,6 +316,9 @@ python3Packages.buildPythonApplication rec {
     # No scaring our users about not running in a docker or a venv
     ./patches/pythonpath-is-a-venv.patch
 
+    # No scaring our users about our install method
+    ./patches/nixos-was-never-supported.patch
+
     # Patch path to ffmpeg binary
     (replaceVars ./patches/ffmpeg-path.patch {
       ffmpeg = "${lib.getExe ffmpeg-headless}";
diff --git a/pkgs/servers/home-assistant/patches/nixos-was-never-supported.patch b/pkgs/servers/home-assistant/patches/nixos-was-never-supported.patch
new file mode 100644
index 000000000000..7dacf9067c08
--- /dev/null
+++ b/pkgs/servers/home-assistant/patches/nixos-was-never-supported.patch
@@ -0,0 +1,13 @@
+diff --git a/homeassistant/components/homeassistant/__init__.py b/homeassistant/components/homeassistant/__init__.py
+index 54c6454167b..026fda54578 100644
+--- a/homeassistant/components/homeassistant/__init__.py
++++ b/homeassistant/components/homeassistant/__init__.py
+@@ -420,7 +420,7 @@ async def async_setup(hass: HomeAssistant, config: ConfigType) -> bool:  # noqa:
+ 
+         installation_type = info["installation_type"][15:]
+         if installation_type in {"Core", "Container"}:
+-            deprecated_method = installation_type == "Core"
++            deprecated_method = False
+             bit32 = _is_32_bit()
+             arch = info["arch"]
+             if bit32 and installation_type == "Container":
diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
index 1c413a38b2a1..149a0d991dab 100644
--- a/pkgs/servers/home-assistant/tests.nix
+++ b/pkgs/servers/home-assistant/tests.nix
@@ -134,6 +134,10 @@ let
       # 2026.5.0: after reload device is in loaded state instead of retry state
       "test_usb_device_reactivity"
     ];
+    homeassistant = [
+      # disabled via nixos-was-never-supported.patch
+      "test_deprecated_installation_issue_core"
+    ];
     homeassistant_connect_zbt2 = [
       # 2026.5.0: after reload device is in loaded state instead of retry state
       "test_usb_device_reactivity"
