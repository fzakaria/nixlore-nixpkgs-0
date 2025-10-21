From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksh93: init at 1.0.10
Date: Tue, 21 Oct 2025 02:53:46 +0000
Message-ID: <453889.rc2446595585@nixpkgs.nixlore.dev>
In-Reply-To: <453889.rc2445775885@nixpkgs.nixlore.dev>
References: <453889@nixpkgs.nixlore.dev> <453889.rc2445775885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453889#discussion_r2446595585
X-GitHub-Login: Prince213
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

Yes, it'll fix the install name of the dylib, but not the binaries itself so this piece of postFixup code is still required I think.
