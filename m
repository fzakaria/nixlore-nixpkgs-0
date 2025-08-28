From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] serve: init at 14.2.4, dokieli: nodePackages.serve -> serve
Date: Thu, 28 Aug 2025 02:05:48 +0000
Message-ID: <437493.rc2305939713@nixpkgs.nixlore.dev>
In-Reply-To: <437493.rc2305896977@nixpkgs.nixlore.dev>
References: <437493@nixpkgs.nixlore.dev> <437493.rc2305896977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437493#discussion_r2305939713
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serve/package.nix b/pkgs/by-name/se/serve/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +    makeWrapper ${lib.getExe nodejs} $out/bin/serve \
> +      --add-flags "$out/lib/serve/main.js"
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };

It should work since https://github.com/Mic92/nix-update/commit/af89623d9a05ef3ffa446c1ee7a03988e6ac61cf, but running this locally will actually replace the hash for pnpmDeps with a version number.
