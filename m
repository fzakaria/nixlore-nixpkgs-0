From: "georgkrause" <georgkrause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tine-outliner: init at 0.8.1
Date: Tue, 27 Oct 2026 16:45:56 +0000
Message-ID: <579655.rc4391522646@nixpkgs.nixlore.dev>
In-Reply-To: <579655.rc4390826418@nixpkgs.nixlore.dev>
References: <579655@nixpkgs.nixlore.dev> <579655.rc4390826418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579655#discussion_r4391522646
X-GitHub-Login: georgkrause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tine/package.nix b/pkgs/by-name/ti/tine/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  tauriBuildFlags = [ "--no-bundle" ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/tine $out/bin/

I am not sure if I understand this correctly. So this might be the default installPhase, in this case its not really useful to copy it over into our package description and we could as well drop it. Thats the part I am confident I got right. 

But if its the default anyway, why is it required to set installFlags or cargoInstallFlags?

I am going to try to figure this on my own, but if you have time and want to leave me a hint I'd be happy to take it!
