From: "tomrfitz" <tomrfitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: fix darwin build, add missing platform wheels
Date: Mon, 16 Mar 2026 04:11:36 +0000
Message-ID: <499992.rc2938043637@nixpkgs.nixlore.dev>
In-Reply-To: <499992.rc2937969826@nixpkgs.nixlore.dev>
References: <499992@nixpkgs.nixlore.dev> <499992.rc2937969826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499992#discussion_r2938043637
X-GitHub-Login: tomrfitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
> @@ -95,6 +96,35 @@ let
>      wrapt
>    ];
>  
> +  darwinExtraWheels =
> +    let
> +      mkWheel = args: fetchPypi ({ format = "wheel"; } // args);
> +    in

yeah i think you're right and will defer to that preference.
i was originally thinking in case another wheel needed to be added in this way the abstraction could be helpful, but i'm probably not involved enough to know that or decide either way. i just amended to resolve this
