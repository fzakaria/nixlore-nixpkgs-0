From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] throttled: 0.11 -> 0.12.2
Date: Sun, 27 Sep 2026 14:14:23 +0000
Message-ID: <545221.rc4115660175@nixpkgs.nixlore.dev>
In-Reply-To: <545221.patch.066568cb8719@nixpkgs.nixlore.dev>
References: <545221@nixpkgs.nixlore.dev> <545221.patch.066568cb8719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545221#discussion_r4115660175
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/throttled/package.nix b/pkgs/by-name/th/throttled/package.nix
> @@ -2,63 +2,61 @@
> [...]
> +  # from littering $out/bin with __pycache__ (the hook strips the environment)
> +  env.PYTHONDONTWRITEBYTECODE = "1";
> +  versionCheckKeepEnvironment = "PYTHONDONTWRITEBYTECODE";
> +
>    meta = {
>      description = "Fix for Intel CPU throttling issues";
>      homepage = "https://github.com/erpalma/throttled";
> +    changelog = "https://github.com/erpalma/throttled/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/erpalma/throttled/releases/tag/${finalAttrs.src.tag}";
```
