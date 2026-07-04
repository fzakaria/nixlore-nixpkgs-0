From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] comfyui: init at 0.29.0; nixos/comfyui: init
Date: Sat, 04 Jul 2026 09:35:18 +0000
Message-ID: <515744.rc3522933689@nixpkgs.nixlore.dev>
In-Reply-To: <515744.rc3522081858@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev> <515744.rc3522081858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744#discussion_r3522933689
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/comfyui-manager/default.nix b/pkgs/development/python-modules/comfyui-manager/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    uv
> +  ];
> +
> +  # `comfyui_manager/__init__.py` imports `comfy.cli_args` at module-load
> +  # time — that only resolves inside a running ComfyUI process, so a regular
> +  # `import comfyui_manager` cannot succeed in isolation.
> +  doCheck = false;
> +  pythonImportsCheck = [ ];

Removed in 8124ed910. Since an empty list is the default for `buildPythonPackage`, the explicit `pythonImportsCheck = [ ]` was unnecessary.
