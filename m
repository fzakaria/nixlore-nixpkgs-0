From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.argostranslate: modernize, update, and enable tests
Date: Tue, 17 Feb 2026 20:33:51 +0000
Message-ID: <491472.rc2818957852@nixpkgs.nixlore.dev>
In-Reply-To: <491472.patch.de5dec98665a@nixpkgs.nixlore.dev>
References: <491472@nixpkgs.nixlore.dev> <491472.patch.de5dec98665a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491472#discussion_r2818957852
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/argostranslate/default.nix b/pkgs/development/python-modules/argostranslate/default.nix
> @@ -18,38 +24,37 @@ let
> [...]
> +  ];
>  
> -  # required for import check to work
> -  # PermissionError: [Errno 13] Permission denied: '/homeless-shelter'
> -  env.HOME = "/tmp";
> +  pythonRelaxDeps = [
> +    "stanza"
> +    "sacremoses" # FIXME: wait for #491271

Wait on https://github.com/NixOS/nixpkgs/pull/491271
