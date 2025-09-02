From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdl3: 3.2.20 -> 3.2.22; disable runtime library loading
Date: Tue, 02 Sep 2025 22:43:31 +0000
Message-ID: <439652.rc2317340737@nixpkgs.nixlore.dev>
In-Reply-To: <439652.patch.56852299a63c@nixpkgs.nixlore.dev>
References: <439652@nixpkgs.nixlore.dev> <439652.patch.56852299a63c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439652#discussion_r2317340737
X-GitHub-Login: pbsds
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

I don't think zenity is linked to? I think it's invoked as a command
