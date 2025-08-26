From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrtag: 0.15.0 -> 0.17.0
Date: Tue, 26 Aug 2025 15:47:48 +0000
Message-ID: <435731.rc2301428549@nixpkgs.nixlore.dev>
In-Reply-To: <435731.patch.cd319b092163@nixpkgs.nixlore.dev>
References: <435731@nixpkgs.nixlore.dev> <435731.patch.cd319b092163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435731#discussion_r2301428549
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrtag/package.nix b/pkgs/by-name/wr/wrtag/package.nix
> @@ -7,16 +7,21 @@
> [...]
>  
> -  vendorHash = "sha256-es6pfWw3NqKKV9jfsgQhEU6IbWeptqbP0yvum/BxOuI=";
> +  vendorHash = "sha256-Baz5oCKh26+t30ZyjfdYt3YobWAxSRwk12wdFEVPLRY=";
> +
> +  postInstall = ''
> +    install -Dm444 contrib/completions/{wrtag,metadata}.fish -t $out/share/fish/vendor_completions.d/
> +    install -Dm444 contrib/completions/wrtag.bash -T $out/share/bash-completions/completions/wrtag
> +  '';

please use `installShellCompletion`
