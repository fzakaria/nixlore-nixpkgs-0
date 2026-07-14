From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Tue, 14 Jul 2026 14:48:52 +0000
Message-ID: <535285.rc3580038496@nixpkgs.nixlore.dev>
In-Reply-To: <535285.rc3579964268@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev> <535285.rc3579964268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#discussion_r3580038496
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/esphome/default.nix b/pkgs/development/python-modules/esphome/default.nix
> @@ -0,0 +1,240 @@
> [...]
> +    # Call the platformio binary directly instead of `python -m
> +    # esphome.platformio_runner`, which tries to import platformio as a Python
> +    # module.
> +    (replaceVars ./platformio-binary-reference.patch { platformioExe = lib.getExe platformio; })
> +  ];
> +
> +  # our Python version needs to match the one used in the platformio-core override
> +  disabled = python.pythonVersion != platformio-core.python.pythonVersion;

The solution is removing platformio from dependencies. Whoever put it there made a mistake.
