From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] somo: 1.1.0 -> 1.3.0
Date: Tue, 16 Sep 2025 14:45:45 +0000
Message-ID: <439590.rc2352761809@nixpkgs.nixlore.dev>
In-Reply-To: <439590.rc2319977497@nixpkgs.nixlore.dev>
References: <439590@nixpkgs.nixlore.dev> <439590.rc2319977497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439590#discussion_r2352761809
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/somo/package.nix b/pkgs/by-name/so/somo/package.nix
> @@ -4,22 +4,28 @@
> [...]
>    };
>  
> -  cargoHash = "sha256-e3NrEfbWz6h9q4TJnn8jnRmMJbeaEc4Yo3hFlaRLzzQ=";
> +  cargoHash = "sha256-xlAdEo11UV1Y49D1LjxH5Oykf/RUoe1w6ZcQpGhfqkk=";
> +
> +  postPatch = ''
> +    substituteInPlace src/services.rs \
> +      --replace-fail '"/etc/services"' '"${iana-etc}/etc/services"'

>Is it possible to patch it to use it during the checkPhase only?

I was unsure how to apply a patch specifically for the `checkPhase`.
Instead, I added a patch https://github.com/NixOS/nixpkgs/pull/439590/commits/5594add116ba829ae5d1e5f18989c464e9ba5c43 that prioritizes the `$NIX_ETC_SERVICES` over the hardcoded path to `/etc/services`.
The code will function as originally designed if the environment variable is not set.
I think it is a reasonable behavior to prioritize the environment variable when it is available.

For context, I considered proposing a feature for upstream to load from an environment variable.
However, specifying the services file with a new CLI option would not solve the `checkPhase` issue, and adding an environment variable like `SOMO_SERVICE_LIST_PATH` did not seem to be a common feature.

The upstream [code](https://github.com/theopfr/somo/blob/v1.2.0/src/services.rs#L69-L122) already has a fallback to `libc` if `/etc/services` is unavailable.
Although I understand that #137601 adds a patch for `glibc`, it appeared not to work even after adding `glibc` to the inputs. This is why I added the current patch.
