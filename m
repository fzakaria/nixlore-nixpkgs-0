From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] esphome: 2026.9.1 -> 2026.10.1
Date: Sat, 31 Oct 2026 15:48:13 +0000
Message-ID: <581242.rc4432300195@nixpkgs.nixlore.dev>
In-Reply-To: <581242.patch.8d0f1c1b278a@nixpkgs.nixlore.dev>
References: <581242@nixpkgs.nixlore.dev> <581242.patch.8d0f1c1b278a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581242#discussion_r4432300195
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
> @@ -179,33 +170,33 @@ python.pkgs.buildPythonApplication (finalAttrs: {
> [...]
> +    "tests/script/test_sync_dependency_versions.py"
> +    # expects PYTHONPATH to be set up in a very specific way
> +    "tests/unit_tests/test_espidf_framework.py::test_install_tool_archives_extracts_pending_in_parallel"
> +    # wants to access /dev/ttyUSB0
> +    "tests/unit_tests/test_main.py::test_upload_using_esptool_arduino_toolchain"
> +    # we are not always on apple silicon
> +    "tests/unit_tests/test_platformio_pch_script.py::test_pch_script_gcc10_wrapper_on_apple_silicon"
>    ];

```suggestion
  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
    # OSError: No username set in the environment
    "tests/unit_tests/test_main.py::test_check_permissions_unreadable_port"
  ];
```
