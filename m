From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.caio: 0.9.22 -> 0.9.25 (python 3.14 support)
Date: Sun, 11 Jan 2026 16:58:06 +0000
Message-ID: <478233.rc2679894860@nixpkgs.nixlore.dev>
In-Reply-To: <478233.patch.149da6f10be6@nixpkgs.nixlore.dev>
References: <478233@nixpkgs.nixlore.dev> <478233.patch.149da6f10be6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478233#discussion_r2679894860
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/caio/default.nix b/pkgs/development/python-modules/caio/default.nix
> @@ -1,36 +1,32 @@
> [...]
>  
>    nativeCheckInputs = [
> -    aiomisc
> -    (pytest-aiohttp.override { pytest-asyncio = pytest-asyncio_0; })
> -    pytest8_3CheckHook
> +    aiomisc-pytest
> +    # (pytest-aiohttp.override { pytest-asyncio = pytest-asyncio_0; })
> +    pytestCheckHook

```suggestion
    aiomisc-pytest
    pytestCheckHook
```

pytest-aiohttp doesn't seem to to be needed at all anymore. Consider just removing it from here.
