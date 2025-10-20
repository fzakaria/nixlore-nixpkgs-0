From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksh93: init at 1.0.10
Date: Mon, 20 Oct 2025 18:22:36 +0000
Message-ID: <453889.rc2445775885@nixpkgs.nixlore.dev>
In-Reply-To: <453889.patch.dc9b67d5c058@nixpkgs.nixlore.dev>
References: <453889@nixpkgs.nixlore.dev> <453889.patch.dc9b67d5c058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453889#discussion_r2445775885
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ks/ksh93/package.nix b/pkgs/by-name/ks/ksh93/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    ./bin/package install $out
> +    runHook postInstall
> +  '';
> +
> +  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''

Can this use `fixDarwinDylibNames`?
