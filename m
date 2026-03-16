From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: fix darwin build, add missing platform wheels
Date: Mon, 16 Mar 2026 03:32:19 +0000
Message-ID: <499992.rc2937969826@nixpkgs.nixlore.dev>
In-Reply-To: <499992.patch.74db14771556@nixpkgs.nixlore.dev>
References: <499992@nixpkgs.nixlore.dev> <499992.patch.74db14771556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499992#discussion_r2937969826
X-GitHub-Login: euank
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

It's partly a matter of taste, but I do feel like `mkWheel` is too light of an abstraction to add yet.
In practice, the abstraction adds 3 LoC (`let ... in`) and it saves 2 LoC (`format = "wheel";` twice), so to me, it seems kinda like a wash.
