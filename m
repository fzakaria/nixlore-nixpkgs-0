From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: enable plugin updates
Date: Thu, 12 Feb 2026 06:51:51 +0000
Message-ID: <489516.rc2797063229@nixpkgs.nixlore.dev>
In-Reply-To: <489516.patch.998d0292a763@nixpkgs.nixlore.dev>
References: <489516@nixpkgs.nixlore.dev> <489516.patch.998d0292a763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489516#discussion_r2797063229
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code-bin/package.nix b/pkgs/by-name/cl/claude-code-bin/package.nix
> @@ -49,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      wrapProgram $out/bin/claude \
>        --set DISABLE_AUTOUPDATER 1 \
> +      --set FORCE_AUTOUPDATE_PLUGINS 1 \

Can wrapProgram do something like:

```sh
if [ -z "${FORCE_AUTOUPDATE_PLUGINS+x}" ]; then
    FORCE_AUTOUPDATE_PLUGINS=1
fi
```

or

```sh
FORCE_AUTOUPDATE_PLUGINS=${FORCE_AUTOUPDATE_PLUGINS-1} 
# Should not be ${FORCE_AUTOUPDATE_PLUGINS:-1}

```
