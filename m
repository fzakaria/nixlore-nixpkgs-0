From: "Parth" <Parth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lockbook: add dep nfs-utils
Date: Wed, 15 Oct 2025 17:12:26 +0000
Message-ID: <452098.rc2433380931@nixpkgs.nixlore.dev>
In-Reply-To: <452098.rc2431119627@nixpkgs.nixlore.dev>
References: <452098@nixpkgs.nixlore.dev> <452098.rc2431119627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452098#discussion_r2433380931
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

I'm not sure what you mean -- the `lockbook` CLI expects `mount.nfs` to be available on the PATH, it invokes it as an external command as a convenience for the user to mount "itself" as a NFS volume.

Hence the dependency and then adding it to the `PATH` at runtime.
