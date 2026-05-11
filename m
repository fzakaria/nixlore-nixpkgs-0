From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lychee: 0.23.0 -> 0.24.1
Date: Mon, 11 May 2026 08:24:44 +0000
Message-ID: <514684.rc3217335729@nixpkgs.nixlore.dev>
In-Reply-To: <514684.rc3217217062@nixpkgs.nixlore.dev>
References: <514684@nixpkgs.nixlore.dev> <514684.rc3217217062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514684#discussion_r3217335729
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/lychee.nix b/pkgs/build-support/testers/lychee.nix
> @@ -68,13 +71,13 @@ let
> [...]
> +            exec lychee --config $configFile ${lib.escapeShellArgs extraArgs} $site "$@"
>            '';
>          };
>        };
>        buildCommand = ''
>          echo Checking internal links on $site
> -        lychee --offline --config $configFile $site
> +        lychee --offline --config $configFile "''${extraArgs[@]}" $site

Yes, the escape creates the correct `"${extraArgs[@]}"` bash syntax that references the sequence of unsplit contents.
`''${` is the escape code for `${` in a Nix `''`-string. It extends the "end quote" sequence in order not to steal more syntax than necessary from the literal's contents.
