From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilibili: enable hardware video decode & improve wayland experience.
Date: Tue, 12 Aug 2025 01:54:44 +0000
Message-ID: <432832.rc2268388739@nixpkgs.nixlore.dev>
In-Reply-To: <432832.patch.e8ae7508cae9@nixpkgs.nixlore.dev>
References: <432832@nixpkgs.nixlore.dev> <432832.patch.e8ae7508cae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432832#discussion_r2268388739
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilibili/package.nix b/pkgs/by-name/bi/bilibili/package.nix
> @@ -32,6 +33,10 @@ stdenv.mkDerivation {
>      dpkg
>    ];
>  
> +  buildInputs = [
> +    libva
> +  ];

I haven't checked the build process for Bilibili but unless there is a check for this library inside of it's build process at build time, all this will do is provide the library to the builder but not the application itself. For that you'd have to add it to it's PATH
