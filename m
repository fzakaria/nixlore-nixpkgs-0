From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.powercalc: init at 1.20.0
Date: Fri, 26 Dec 2025 18:11:04 +0000
Message-ID: <447189.c3693194333@nixpkgs.nixlore.dev>
In-Reply-To: <447189@nixpkgs.nixlore.dev>
References: <447189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447189#issuecomment-3693194333
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```pytb
bramstroker/powercalc> ImportError while loading conftest '/build/source/tests/conftest.py'.
bramstroker/powercalc> tests/conftest.py:22: in <module>
bramstroker/powercalc>     from custom_components.powercalc.const import (
bramstroker/powercalc> custom_components/powercalc/__init__.py:93: in <module>
bramstroker/powercalc>     from .discovery import DiscoveryManager, DiscoveryStatus
bramstroker/powercalc> custom_components/powercalc/discovery.py:37: in <module>
bramstroker/powercalc>     from .helpers import get_or_create_unique_id
bramstroker/powercalc> custom_components/powercalc/helpers.py:23: in <module>
bramstroker/powercalc>     from custom_components.powercalc.power_profile.power_profile import PowerProfile
bramstroker/powercalc> custom_components/powercalc/power_profile/power_profile.py:14: in <module>
bramstroker/powercalc>     from homeassistant.components.camera import DOMAIN as CAMERA_DOMAIN
bramstroker/powercalc> /nix/store/b3ajfxd513xc325xiwy4nx4xhd2br754-homeassistant-2025.12.4/lib/python3.13/site-packages/homeassistant/components/camera/__init__.py:77: in <module>
bramstroker/powercalc>     from .img_util import (
bramstroker/powercalc> /nix/store/b3ajfxd513xc325xiwy4nx4xhd2br754-homeassistant-2025.12.4/lib/python3.13/site-packages/homeassistant/components/camera/img_util.py:8: in <module>
bramstroker/powercalc>     from turbojpeg import TurboJPEG
bramstroker/powercalc> E   ModuleNotFoundError: No module named 'turbojpeg'
```
```patch
diff --git a/pkgs/servers/home-assistant/custom-components/powercalc/package.nix b/pkgs/servers/home-assistant/custom-components/powercalc/package.nix
index 93b3e5db7490..2b96fcadcadc 100644
--- a/pkgs/servers/home-assistant/custom-components/powercalc/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/powercalc/package.nix
@@ -5,6 +5,7 @@
   nix-update-script,
   numpy,
   # Test dependencies
+  home-assistant,
   pytestCheckHook,
   pytest-homeassistant-custom-component,
   pytest-freezegun,
@@ -30,7 +31,8 @@ buildHomeAssistantComponent rec {
     pytestCheckHook
     aioresponses
     pytest-freezegun
-  ];
+  ]
+  ++ home-assistant.getPackages "camera" home-assistant.python.pkgs;
 
   preCheck = ''
     patchShebangs --build tests/setup.sh
