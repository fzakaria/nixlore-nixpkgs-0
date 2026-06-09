From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ona-cli: init at 20260522.11804.0
Date: Tue, 09 Jun 2026 22:34:42 +0000
Message-ID: <529948.rc3384262687@nixpkgs.nixlore.dev>
In-Reply-To: <529948.rc3383126867@nixpkgs.nixlore.dev>
References: <529948@nixpkgs.nixlore.dev> <529948.rc3383126867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529948#discussion_r3384262687
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/ona-cli/package.nix b/pkgs/by-name/on/ona-cli/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 $src $out/bin/ona
> +
> +    runHook postInstall
> +  '';
> +

@filiptronicek this indeed does work and this is a common pattern throughout Nixpkgs, especially for packages that are downloaded as raw binaries rather than in an archive file.

The only thing I'd suggest to change to make it more idiomatic is to make it `${finalAttrs.src}`
