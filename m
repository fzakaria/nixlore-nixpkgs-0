From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdl3: 3.2.20 -> 3.2.22; disable runtime library loading
Date: Tue, 02 Sep 2025 22:48:29 +0000
Message-ID: <439652.rc2317346692@nixpkgs.nixlore.dev>
In-Reply-To: <439652.rc2317340737@nixpkgs.nixlore.dev>
References: <439652@nixpkgs.nixlore.dev> <439652.rc2317340737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439652#discussion_r2317346692
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
> @@ -160,7 +143,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    ++ lib.optionals ibusSupport [
> +      # sdl3 only uses some constants of the ibus headers
> +      # it never actually loads the library
> +      # thus, it also does not have to care about gtk integration,
> +      # so using ibusMinimal avoids an unnecessarily large closure here.
> +      ibusMinimal
> +    ]
> +    ++ lib.optional waylandSupport zenity;

indeed, good catch: https://github.com/libsdl-org/SDL/blob/d14cbd7b509c986708e03708096015c4023099f6/src/dialog/unix/SDL_zenitydialog.c#L350
And we even patch sdl to use an absolute path for that.
