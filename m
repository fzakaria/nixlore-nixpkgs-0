From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.prefect: 3.5.0 -> 3.7.0
Date: Wed, 06 May 2026 23:28:04 +0000
Message-ID: <514306.rc3198111859@nixpkgs.nixlore.dev>
In-Reply-To: <514306.patch.c69e85dc5553@nixpkgs.nixlore.dev>
References: <514306@nixpkgs.nixlore.dev> <514306.patch.c69e85dc5553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514306#discussion_r3198111859
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prefect/default.nix b/pkgs/development/python-modules/prefect/default.nix
> @@ -49,46 +54,50 @@
> [...]
> +    (replaceVars ./version.patch {
> +      inherit (finalAttrs) version;
> +    })
> +  ];
> +
> +  # wanted by hatchling
> +  nativeBuildInputs = [
> +    (writeShellScriptBin "git" "false")

Maybe it would be better to patch the place were `git` is called.
