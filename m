From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] concord-tui: init at 2.2.2
Date: Sun, 07 Jun 2026 22:08:42 +0000
Message-ID: <525608.rc3370164826@nixpkgs.nixlore.dev>
In-Reply-To: <525608.rc3336039620@nixpkgs.nixlore.dev>
References: <525608@nixpkgs.nixlore.dev> <525608.rc3336039620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525608#discussion_r3370164826
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concord-tui/package.nix b/pkgs/by-name/co/concord-tui/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-iwUzRHtOmFK8HSaOKPYGiN1dtk4oMXhoGnqTCrYURpc=";
> +
> +  cargoBuildFlags = [ "--features=voice-playback" ];
> +
> +  buildInputs = [
> +    alsa-lib

I was suggesting to use something like `++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ]`, not for the dependency to be removed outright
