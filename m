From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscar64: init at 1.32.263
Date: Sun, 21 Sep 2025 09:56:54 +0000
Message-ID: <436298.rc2366155354@nixpkgs.nixlore.dev>
In-Reply-To: <436298.rc2296674168@nixpkgs.nixlore.dev>
References: <436298@nixpkgs.nixlore.dev> <436298.rc2296674168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436298#discussion_r2366155354
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/oscar64/package.nix b/pkgs/by-name/os/oscar64/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    "-C ./make"
> +    "prefix=$(out)"
> +  ];
> +
> +  buildFlags = [ "compiler" ];
> +
> +  buildInputs = lib.optionals stdenv.isLinux [
> +    xorg.libX11

FYI, libx11 turned out to be a superfluous dependency anyway, my latest commit dropped it.
