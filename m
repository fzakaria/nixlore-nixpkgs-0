From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmd-server: 1.13.0 -> 1.14.1
Date: Mon, 23 Mar 2026 17:47:07 +0000
Message-ID: <502650.rc2976605609@nixpkgs.nixlore.dev>
In-Reply-To: <502650@nixpkgs.nixlore.dev>
References: <502650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502650#discussion_r2976605609
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fm/fmd-server/web-ui.nix b/pkgs/by-name/fm/fmd-server/web-ui.nix
> @@ -0,0 +1,47 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p "$out"
> +    cp -r web/dist "$out"
> +    runHook postInstall
> +  '';

Since these attributes are the only attributes that will be left, I'd define the `passsthru.ui` attribute straight inside `package.nix`, and avoid using `callPackage` (I'm afraid that using `callPackage` as an argument will have unexpected consequences in some scenarios).
