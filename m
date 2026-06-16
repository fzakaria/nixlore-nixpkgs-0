From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mumble, murmur, mumble_overlay: migrate to pkgs/by-name
Date: Tue, 16 Jun 2026 20:31:52 +0000
Message-ID: <530537.rc3423846562@nixpkgs.nixlore.dev>
In-Reply-To: <530537.patch.7306d692f3c4@nixpkgs.nixlore.dev>
References: <530537@nixpkgs.nixlore.dev> <530537.patch.7306d692f3c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530537#discussion_r3423846562
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mumble/package.nix b/pkgs/by-name/mu/mumble/package.nix
> @@ -0,0 +1,201 @@
> [...]
> +      --only-appbundle \
> +      --version "${finalAttrs.version}"
> +
> +    mkdir -p $out/Applications $out/bin
> +    mv $out/Mumble.app $out/Applications/Mumble.app
> +
> +    # ensure that the app can be started from the shell
> +    makeBinaryWrapper $out/Applications/Mumble.app/Contents/MacOS/mumble $out/bin/mumble

Why a wrapper with no wrapping?

Isn't this just an over-engineered `ln -s`?

Maybe `--inherit-argv0` was intended, and/or some other wrapper features?
