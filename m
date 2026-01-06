From: "shikanime" <shikanime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sapling: 0.2.20240718-145624+f4e9df48 -> 0.2.20250521-115337+25ed6ac4
Date: Tue, 06 Jan 2026 02:49:21 +0000
Message-ID: <459586.rc2663402200@nixpkgs.nixlore.dev>
In-Reply-To: <459586.rc2650959176@nixpkgs.nixlore.dev>
References: <459586@nixpkgs.nixlore.dev> <459586.rc2650959176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459586#discussion_r2663402200
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sapling/package.nix b/pkgs/by-name/sa/sapling/package.nix
> @@ -162,26 +159,29 @@ python311Packages.buildPythonApplication {
> [...]
>    '';
>  
> -  # Expose isl to nix repl as sapling.isl.
> -  passthru.isl = isl;
> +  passthru = {
> +    # Expose isl to nix repl as sapling.isl.
> +    isl = isl;
> +    updateScript = ./update.sh;

I'm not familiar with the behaviour of the `nix-update-script`. The update script performs a variety of funky stuffs, such as computing the missing lockfiles in subdirectories. Could you provide a basic overview of how we could use it in this context, @gepbird?
