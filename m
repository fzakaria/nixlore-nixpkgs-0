From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.litellm: 1.102.1 -> 1.106.2
Date: Thu, 22 Oct 2026 19:44:19 +0000
Message-ID: <568832.rc4352769172@nixpkgs.nixlore.dev>
In-Reply-To: <568832.patch.de29cf83f8f5@nixpkgs.nixlore.dev>
References: <568832@nixpkgs.nixlore.dev> <568832.patch.de29cf83f8f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568832#discussion_r4352769172
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/litellm-proxy-extras/default.nix b/pkgs/development/python-modules/litellm-proxy-extras/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  sourceRoot = "${finalAttrs.src.name}/litellm-proxy-extras";
> +
> +  postPatch = ''
> +    actual_version=$(${lib.getExe tomlq} --raw --file pyproject.toml "project.version")
> +    if [ "$actual_version" != "$version" ]; then
> +      echo "litellm-proxy-extras version ($version) does not match pyproject.toml ($actual_version)" >&2
> +      exit 1
> +    fi

This is already done by the `pythonMetadataCheckHook`.
