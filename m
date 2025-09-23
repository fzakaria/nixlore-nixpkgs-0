From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backrest: 1.8.1 -> 1.9.2
Date: Tue, 23 Sep 2025 20:59:11 +0000
Message-ID: <443695.rc2373436915@nixpkgs.nixlore.dev>
In-Reply-To: <443695.patch.792b5709782b@nixpkgs.nixlore.dev>
References: <443695@nixpkgs.nixlore.dev> <443695.patch.792b5709782b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443695#discussion_r2373436915
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/backrest/package.nix b/pkgs/by-name/ba/backrest/package.nix
> @@ -98,6 +98,9 @@ buildGoModule {
>      export HOME=$(pwd)
>    '';
>  
> +  # panic due to /etc/protocols on darwin
> +  doCheck = !stdenv.isDarwin;
> +

Can you try adding `__darwinAllowLocalNetworking = true` instead?
