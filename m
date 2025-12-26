From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.powercalc: init at 1.20.0
Date: Fri, 26 Dec 2025 18:14:09 +0000
Message-ID: <447189.c3693197716@nixpkgs.nixlore.dev>
In-Reply-To: <447189@nixpkgs.nixlore.dev>
References: <447189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447189#issuecomment-3693197716
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And even then the tests don't work against Home Asisstant 2025.12.4.
```pytb
________ ERROR collecting tests/config_flow/test_virtual_power_wled.py _________
ImportError while importing test module '/build/source/tests/config_flow/test_virtual_power_wled.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/config_flow/test_virtual_power_wled.py:21: in <module>
    import custom_components.test.sensor as test_sensor_platform
custom_components/test/sensor.py:15: in <module>
    from homeassistant.const import (
E   ImportError: cannot import name 'POWER_VOLT_AMPERE_REACTIVE' from 'homeassistant.const' (/nix/store/b3ajfxd513xc325xiwy4nx4xhd2br754-homeassistant-2025.12.4/lib/python3.13/site-packages/homeassistant/const.py)
_________________ ERROR collecting tests/strategy/test_wled.py _________________
ImportError while importing test module '/build/source/tests/strategy/test_wled.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/strategy/test_wled.py:29: in <module>
    import custom_components.test.sensor as test_sensor_platform
custom_components/test/sensor.py:15: in <module>
    from homeassistant.const import (
E   ImportError: cannot import name 'POWER_VOLT_AMPERE_REACTIVE' from 'homeassistant.const' (/nix/store/b3ajfxd513xc325xiwy4nx4xhd2br754-homeassistant-2025.12.4/lib/python3.13/site-packages/homeassistant/const.py)
```
Should probably be just `VOLT_AMPERE_REACTIVE`.
