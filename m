From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collectl: init at 4.3.20.1
Date: Wed, 13 Aug 2025 11:56:19 +0000
Message-ID: <433364.rc2273167210@nixpkgs.nixlore.dev>
In-Reply-To: <433364@nixpkgs.nixlore.dev>
References: <433364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433364#discussion_r2273167210
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collectl/linux.nix b/pkgs/by-name/co/collectl/linux.nix
> @@ -0,0 +1,127 @@
> [...]
> +    substituteInPlace $out/share/collectl/graphite.ph \
> +      --replace-fail '`hostname`' '`${inetutils}/bin/hostname`' \
> +      --replace-fail '`hostname -f`' '`${inetutils}/bin/hostname -f`'
> +
> +    # Patch hardcoded paths in vmsum.ph
> +    substituteInPlace $out/share/collectl/vmsum.ph \
> +      --replace-fail '`hostname`' '`${inetutils}/bin/hostname`'
> +  '';

It would be more legible to use `.patch` files and the `pkgs.replaceVars` function. Here's an example on how to implement that:
https://github.com/NixOS/nixpkgs/blob/2e37ab61069f944cd7e6374f76241fe244267d62/pkgs/by-name/xe/xen/package.nix#L92-L169
https://github.com/NixOS/nixpkgs/blob/2e37ab61069f944cd7e6374f76241fe244267d62/pkgs/by-name/xe/xen/package.nix#L185
