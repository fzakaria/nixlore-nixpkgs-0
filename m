From: "Parth" <Parth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lockbook: add dep nfs-utils
Date: Thu, 16 Oct 2025 14:27:41 +0000
Message-ID: <452098.rc2436195671@nixpkgs.nixlore.dev>
In-Reply-To: <452098.rc2431119627@nixpkgs.nixlore.dev>
References: <452098@nixpkgs.nixlore.dev> <452098.rc2431119627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452098#discussion_r2436195671
X-GitHub-Login: Parth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lockbook/package.nix b/pkgs/by-name/lo/lockbook/package.nix
> @@ -24,7 +29,16 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  nativeBuildInputs = [
> +    installShellFiles
> +  ]
> +  ++ lib.optionals isLinux [ makeWrapper ];
> +
> +  postFixup = lib.optionalString isLinux ''
> +    wrapProgram $out/bin/lockbook \
> +      --prefix PATH : "${lib.makeBinPath [ nfs-utils ]}"

It's not optional, it's one of the primary intended ways to use the CLI long term. 

Overall this CLI has very few dependencies, is there a reason you're hesitant to add nfs-utils as a dependency?
