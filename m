From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olympus: add finderHints argument
Date: Thu, 11 Sep 2025 20:47:39 +0000
Message-ID: <441721.rc2342305184@nixpkgs.nixlore.dev>
In-Reply-To: <441721.rc2341807952@nixpkgs.nixlore.dev>
References: <441721@nixpkgs.nixlore.dev> <441721.rc2341807952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441721#discussion_r2342305184
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olympus/package.nix b/pkgs/by-name/ol/olympus/package.nix
> @@ -49,6 +50,12 @@ let
>      else
>        (wrapper-to-env miniinstallerWrapper);
>  
> +  finderHints' =
> +    if lib.isList finderHints then
> +      lib.concatMapStringsSep ":" (hint: "${hint}") finderHints

This will leave a trailing slash, which may introduce double trailing slashes if the user input already has a trailing slash. Though it does not seem to matter here.
