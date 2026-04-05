From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renpy: 8.4.1.25072401 -> 8.5.2.26010301-unstable-2026-03-27; add ulysseszhan as maintainer
Date: Sun, 05 Apr 2026 19:14:01 +0000
Message-ID: <504002.rc3037242567@nixpkgs.nixlore.dev>
In-Reply-To: <504002.rc3036716503@nixpkgs.nixlore.dev>
References: <504002@nixpkgs.nixlore.dev> <504002.rc3036716503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504002#discussion_r3037242567
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renpy/package.nix b/pkgs/by-name/re/renpy/package.nix
> @@ -50,86 +113,157 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    makeWrapper ${lib.getExe pythonRunTime} $out/bin/renpy --add-flags "$out/share/renpy/renpy.py" ${
> +      # add zenity for file dialogs (https://github.com/renpy/renpy/blob/8.5.2.26010301/src/tinyfiledialogs/tinyfiledialogs.c#L188)
> +      lib.optionalString (!minimal) "--prefix PATH : ${lib.makeBinPath [ zenity ]}"
> +    }
> +    ${lib.optionalString minimal ''
> +      # delete files not necessary at runtime
> +      find $out/share/renpy/renpy -type f -regextype posix-egrep -regex '.*\.(py|pyx|pyd|pxd|pyi|pxi|rpy|rpym)$' -delete
> +      find $out/share/renpy/renpy -type d -name __pycache__ -exec rm -rf {} +

Okay I think I'll just use `env.PYTHONDONTWRITEBYTECODE = "1";` to avoid removing `__pycache__` and also avoid confusion here.
