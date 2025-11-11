From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] various: modernize derivations, remove unnecessary recursiveness
Date: Tue, 11 Nov 2025 20:37:06 +0000
Message-ID: <460756.rc2515710046@nixpkgs.nixlore.dev>
In-Reply-To: <460756.patch.70947273a4e7@nixpkgs.nixlore.dev>
References: <460756@nixpkgs.nixlore.dev> <460756.patch.70947273a4e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460756#discussion_r2515710046
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/whatstyle/default.nix b/pkgs/development/tools/misc/whatstyle/default.nix
> @@ -11,15 +11,15 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>    };
>  
>    # Fix references to previous version, to avoid confusion:
>    postPatch = ''
>      substituteInPlace setup.py --replace 0.1.6 ${version}
> -    substituteInPlace ${pname}.py --replace 0.1.6 ${version}
> +    substituteInPlace whatstyle.py --replace 0.1.6 ${version}
>    '';

Use --replace-fail here instead
