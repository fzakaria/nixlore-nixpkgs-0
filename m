From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] steelix: fix themes and grammars not being packaged
Date: Wed, 03 Jun 2026 17:24:04 +0000
Message-ID: <524953.rc3350561441@nixpkgs.nixlore.dev>
In-Reply-To: <524953.r4420994851@nixpkgs.nixlore.dev>
References: <524953@nixpkgs.nixlore.dev> <524953.r4420994851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524953#discussion_r3350561441
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steelix/package.nix b/pkgs/by-name/st/steelix/package.nix
> @@ -34,15 +34,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      HELIX_DISABLE_AUTO_GRAMMAR_BUILD = "1";
> -    HELIX_DEFAULT_RUNTIME = helix.runtime;
>    };
>  
>    postInstall = ''
>      installShellCompletion contrib/completion/hx.{bash,fish,zsh}
> -    mkdir -p $out/share/{applications,icons/hicolor/256x256/apps}
> +    mkdir -p $out/share/{applications,icons/hicolor/256x256/apps,runtime}

The `helix` derivation output doesn't contain the runtime directory, it's not wrong but it's also not needed and different from what has been done for `helix`.
In general one of the advantages of putting stuff into different outputs is that they can be garbage collected separately but this not the case because here `$out/bin/hx` links the runtime directory, even if it's in a different store path.
