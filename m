From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] music-assistant: 2.7.11 -> 2.8.4
Date: Fri, 03 Apr 2026 19:31:06 +0000
Message-ID: <503933.rc3034100851@nixpkgs.nixlore.dev>
In-Reply-To: <503933.patch.0732ea4fd6a1@nixpkgs.nixlore.dev>
References: <503933@nixpkgs.nixlore.dev> <503933.patch.0732ea4fd6a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503933#discussion_r3034100851
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -14,20 +14,12 @@ let
> [...]
> -        };
> +      music-assistant-models = super.music-assistant-models.overridePythonAttrs (oldAttrs: {
> +        version = "1.1.108";
>  
> -        postPatch = ''
> -          substituteInPlace pyproject.toml \
> -            --replace-fail "0.0.0" "${version}"
> -        '';

Why did you remove `postPatch`?

https://github.com/music-assistant/models/blob/1.1.108/pyproject.toml#L18-L19
