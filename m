From: "Petingoso" <Petingoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olympus: add finderHints argument
Date: Thu, 11 Sep 2025 17:01:08 +0000
Message-ID: <441721.rc2341807952@nixpkgs.nixlore.dev>
In-Reply-To: <441721.patch.839a86b3f21f@nixpkgs.nixlore.dev>
References: <441721@nixpkgs.nixlore.dev> <441721.patch.839a86b3f21f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441721#discussion_r2341807952
X-GitHub-Login: Petingoso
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

maybe `lib.makeSearchPath "" finderHints` as defined [here](https://nixos.org/manual/nixpkgs/stable/#function-library-lib.strings.makeSearchPath)
