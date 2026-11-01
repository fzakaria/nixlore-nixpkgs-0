From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] python3Packages.gluonts: 0.16.2 -> 0.17.0
Date: Sun, 01 Nov 2026 10:45:48 +0000
Message-ID: <581221.rc4435292968@nixpkgs.nixlore.dev>
In-Reply-To: <581221.patch.fcd6250fcc0a@nixpkgs.nixlore.dev>
References: <581221@nixpkgs.nixlore.dev> <581221.patch.fcd6250fcc0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581221#discussion_r4435292968
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gluonts/default.nix b/pkgs/development/python-modules/gluonts/default.nix
> @@ -33,39 +32,32 @@
> [...]
>      repo = "gluonts";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-h0+RYgGMz0gPchiKGIu0/NGcWBky5AWNTJKzoupn/iQ=";
> +    hash = "sha256-9X+cTwaoCsAgrjaZtWjDYDjYZO6MNPuBt0oGQUH8/nc=";
>    };
>  
> -  # pydantic.v1.errors.ConfigError: unable to infer type for attribute "target"
> -  disabled = pythonAtLeast "3.14";

This needs to be put back:
```nix
  jj# pydantic.v1.errors.ConfigError: unable to infer type for attribute "target"
  # Fixed by pydantic>=2.13 (not in 26.05)
  disabled = pythonAtLeast "3.14";
```
