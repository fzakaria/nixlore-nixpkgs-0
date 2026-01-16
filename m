From: "orzklv" <orzklv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] e-imzo: fix missing libudev & system on boot error message
Date: Fri, 16 Jan 2026 17:51:06 +0000
Message-ID: <478414.rc2699442482@nixpkgs.nixlore.dev>
In-Reply-To: <478414.rc2699299438@nixpkgs.nixlore.dev>
References: <478414@nixpkgs.nixlore.dev> <478414.rc2699299438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478414#discussion_r2699442482
X-GitHub-Login: orzklv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/e-imzo.nix b/nixos/modules/services/security/e-imzo.nix
> @@ -38,6 +38,13 @@ in
> [...]
>          RestartSec = 1;
> +        ExecStartPre = [
> +          (pkgs.writeShellScript "e-imzo-check-port-availability" ''
> +            until [ -z "$(${pkgs.iproute2}/bin/ss -tuln | grep -E ':(64646|64443)\>')" ]; do
> +              sleep 1
> +            done
> +          '')
> +        ];

@SuperSandro2000 my apologies for the confusion. What @shakhzodkudratov was trying to say by ...

> "We can't just allocate random ports, since they are hardcoded inside java application" 

...is that, the e-imzo software (or precisely, a java web app itself) is something that we don't have access to change anything in the codebase and do "fixed release" for improper port selection and this is something created by other company (gov. org) and distributed by them as well. the software has been like that all the time and to this day, linux users used to add shell script that runs the server app to auto start of gnome or kde and have no issues since the browser extension is also something created by "them".

this was something that we could come up with, if there's a better/recommended way or solution, please let us know, we really would love to use/know that safer approach, we might be missing something.
