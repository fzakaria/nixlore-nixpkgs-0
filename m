From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectralsuite: init at 2.2.0
Date: Fri, 21 Nov 2025 10:03:54 +0000
Message-ID: <463653.rc2549212245@nixpkgs.nixlore.dev>
In-Reply-To: <463653@nixpkgs.nixlore.dev>
References: <463653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463653#discussion_r2549212245
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/SpectralSuite/package.nix b/pkgs/by-name/sp/SpectralSuite/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Collection of audio plugins for spectral manipulation";
> +    longDescription = "Collection of audio plugins that utilise the FFT algorithm to manipulate the spectral components of the input audio";
> +    homepage = "https://github.com/andrewreeman/spectralsuite";
> +    platforms = [ "x86_64-linux" ];

the upstream supports Mac btw. set this to `lib.platforms.linux ++ lib.platforms.darwin`, so that Ofborg or anyone with Nixpkgs-review could build it without manually editing this line. if some arch fails, only then remove it
