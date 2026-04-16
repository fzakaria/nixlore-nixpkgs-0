From: "karlbeecken" <karlbeecken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: 2026.3.3 -> 2026.4.0
Date: Thu, 16 Apr 2026 19:03:13 +0000
Message-ID: <510390.c4262693227@nixpkgs.nixlore.dev>
In-Reply-To: <510390@nixpkgs.nixlore.dev>
References: <510390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510390#issuecomment-4262693227
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, I get this error when building with the PR branch:
```
❯ sudo -u esphome nix shell github:NixOS/nixpkgs/pull/510390/head#esphome -c esphome compile /var/lib/esphome/esp32-blinker.yaml
INFO ESPHome 2026.4.0
INFO Reading configuration /var/lib/esphome/esp32-blinker.yaml...
WARNING The 'custom_components' folder is deprecated and will be removed in 2026.6.0. Please use 'external_components' instead. See https://esphome.io/components/external_components.html for more information.
INFO Generating C++ source...
INFO Setting CONFIG_LWIP_MAX_SOCKETS to 12 (TCP=6 [api=3, captive_portal=3], UDP=3 [captive_portal=1, mdns=2], TCP_LISTEN=3 [api=1, ota=1, web_server_base=1])
INFO Core config or version changed, cleaning build files...
INFO Compiling app... Build path: /var/lib/esphome/.esphome/build/esp32-blinker
Traceback (most recent call last):
  File "<frozen runpy>", line 198, in _run_module_as_main
  File "<frozen runpy>", line 88, in _run_code
  File "/nix/store/d77pny976f0ri05cnbmbdy2z388z2rwg-esphome-2026.4.0/lib/python3.13/site-packages/esphome/platformio_runner.py", line 144, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/d77pny976f0ri05cnbmbdy2z388z2rwg-esphome-2026.4.0/lib/python3.13/site-packages/esphome/platformio_runner.py", line 105, in main
    patch_structhash()
    ~~~~~~~~~~~~~~~~^^
  File "/nix/store/d77pny976f0ri05cnbmbdy2z388z2rwg-esphome-2026.4.0/lib/python3.13/site-packages/esphome/platformio_runner.py", line 28, in patch_structhash
    from platformio.run import cli, helpers
ModuleNotFoundError: No module named 'platformio'
```
Against unstable, everything works fine:
```
❯ sudo -u esphome nix shell github:NixOS/nixpkgs/nixos-unstable#esphome -c esphome compile /var/lib/esphome/esp32-blinker.yaml
INFO ESPHome 2026.3.3
INFO Reading configuration /var/lib/esphome/esp32-blinker.yaml...
WARNING The 'custom_components' folder is deprecated and will be removed in 2026.6.0. Please use 'external_components' instead. See https://esphome.io/components/external_components.html for more information.
INFO Generating C++ source...
INFO Setting CONFIG_LWIP_MAX_SOCKETS to 12 (TCP=6 [api=3, captive_portal=3], UDP=3 [captive_portal=1, mdns=2], TCP_LISTEN=3 [api=1, ota=1, web_server_base=1])
INFO Compiling app... Build path: /var/lib/esphome/.esphome/build/esp32-blinker
Processing esp32-blinker (board: esp32-s3-devkitc-1; framework: arduino, espidf; platform: https://github.com/pioarduino/platform-espressif32/releases/download/55.03.37/platform-espressif32.zip)
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Tool Manager: Installing https://github.com/espressif/arduino-esp32/releases/download/3.3.7/esp32-core-3.3.7.tar.xz
Downloading  [####################################]  100%
Unpacking  [####################################]  100%
Tool Manager: framework-arduinoespressif32@3.3.7 has been installed!
[...]
```
