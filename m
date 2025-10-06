From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel: 0.12.3 -> 0.12.9
Date: Mon, 06 Oct 2025 10:42:58 +0000
Message-ID: <445185.rc2405668201@nixpkgs.nixlore.dev>
In-Reply-To: <445185.patch.17bc493e8889@nixpkgs.nixlore.dev>
References: <445185@nixpkgs.nixlore.dev> <445185.patch.17bc493e8889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445185#discussion_r2405668201
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beszel/package.nix b/pkgs/by-name/be/beszel/package.nix
> @@ -45,18 +51,21 @@ buildGoModule rec {
> [...]
> -  sourceRoot = "${src.name}/beszel";
> +  sourceRoot = "${src.name}";
>  
> -  vendorHash = "sha256-Nd2jDlq+tdGrgxU6ZNgj9awAb+G/yDqY1J15dpMcjtw=";
> +  vendorHash = goHash;
> +
> +  # TODO remove when #441125 is merged into master
> +  postPatch = ''substituteInPlace go.mod --replace "go 1.25.1" "go 1.25.0"'';

#441125  is merged into master !
