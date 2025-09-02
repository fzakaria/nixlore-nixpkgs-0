From: "Aceroph" <Aceroph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eiffel-studio-bin: init into 19.05
Date: Tue, 02 Sep 2025 13:56:53 +0000
Message-ID: <438978.rc2316180078@nixpkgs.nixlore.dev>
In-Reply-To: <438978.rc2314583536@nixpkgs.nixlore.dev>
References: <438978@nixpkgs.nixlore.dev> <438978.rc2314583536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438978#discussion_r2316180078
X-GitHub-Login: Aceroph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eiffel-studio-bin/package.nix b/pkgs/by-name/ei/eiffel-studio-bin/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  build ? "103187",
> +  libraries ? [ ],
> +  platform ? "linux-x86-64",
> +  version ? "19.05",
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "eiffelstudio-bin";

Eiffel studio has special needs when it comes to compiling, it needs a working installation of itself in order to compile another. In other words, it is its own compiler.

The `eiffel-studio` would have `eiffel-studio-bin` as a (native?)build input.
