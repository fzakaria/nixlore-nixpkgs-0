From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Tue, 14 Jul 2026 14:47:24 +0000
Message-ID: <535285.rc3580026731@nixpkgs.nixlore.dev>
In-Reply-To: <535285.rc3579964268@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev> <535285.rc3579964268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#discussion_r3580026731
X-GitHub-Login: hesiod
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

See prior discussion: https://github.com/NixOS/nixpkgs/pull/535285#issuecomment-4826360379
This is due to the platformio packaging mess.
Is there a better way to handle the Darwin situation?
