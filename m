From: "Parth" <Parth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lockbook: add dep nfs-utils
Date: Fri, 17 Oct 2025 13:32:00 +0000
Message-ID: <452098.rc2440045695@nixpkgs.nixlore.dev>
In-Reply-To: <452098.rc2437592997@nixpkgs.nixlore.dev>
References: <452098@nixpkgs.nixlore.dev> <452098.rc2437592997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452098#discussion_r2440045695
X-GitHub-Login: Parth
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

Sorry about that I squashed incorrectly and undid all the review comments. I fixed it now, however.
