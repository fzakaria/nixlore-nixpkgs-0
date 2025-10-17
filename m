From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lockbook: add dep nfs-utils
Date: Fri, 17 Oct 2025 12:50:59 +0000
Message-ID: <452098.rc2439896831@nixpkgs.nixlore.dev>
In-Reply-To: <452098.rc2437592997@nixpkgs.nixlore.dev>
References: <452098@nixpkgs.nixlore.dev> <452098.rc2437592997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452098#discussion_r2439896831
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lockbook/package.nix b/pkgs/by-name/lo/lockbook/package.nix
> @@ -24,7 +29,16 @@ rustPlatform.buildRustPackage rec {
>      "lockbook"
>    ];
>  
> -  nativeBuildInputs = [ installShellFiles ];
> +  nativeBuildInputs = [
> +    installShellFiles
> +  ]
> +  ++ lib.optionals isLinux [ makeWrapper ];

You seem to have marked this as resolved but have not actually changed anything.
