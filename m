From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ocamlPackages.raven: init at 1.0.0_alpha2
Date: Mon, 03 Nov 2025 10:13:59 +0000
Message-ID: <445206.rc2485965432@nixpkgs.nixlore.dev>
In-Reply-To: <445206.patch.b08bb2b795b3@nixpkgs.nixlore.dev>
References: <445206@nixpkgs.nixlore.dev> <445206.patch.b08bb2b795b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445206#discussion_r2485965432
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/raven/rune.nix b/pkgs/development/ocaml-modules/raven/rune.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  inherit (raven) version src postUnpack;
> +
> +  sandboxProfile = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    (allow iokit-open)
> +    (allow file-read* (subpath "/System/Library/Extensions"))
> +    (allow mach-lookup (global-name "com.apple.MTLCompilerService"))
> +  '';

I am not familiar with this (and macOS in general). Can you explain in a few words why this is required and what this is doing?
