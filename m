From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: move python libraries into 'lib' output
Date: Wed, 10 Sep 2025 20:45:04 +0000
Message-ID: <438958.rc2337853180@nixpkgs.nixlore.dev>
In-Reply-To: <438958.rc2332776080@nixpkgs.nixlore.dev>
References: <438958@nixpkgs.nixlore.dev> <438958.rc2332776080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438958#discussion_r2337853180
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -280,6 +284,7 @@ python3Packages.buildPythonApplication rec {
>      makeWrapperArgs+=(
>        "''${qtWrapperArgs[@]}"
>        --prefix PATH ':' "${lame}/bin:${mpv-unwrapped}/bin"
> +      --prefix PYTHONPATH ':' "$lib/lib/python${python3.pythonVersion}/site-packages"

Oh, I didn't notice the other occurrences. Nice!
