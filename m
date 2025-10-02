From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: set pname and version
Date: Thu, 02 Oct 2025 23:23:04 +0000
Message-ID: <448051.rc2400383831@nixpkgs.nixlore.dev>
In-Reply-To: <448051.patch.02dbb29ad960@nixpkgs.nixlore.dev>
References: <448051@nixpkgs.nixlore.dev> <448051.patch.02dbb29ad960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448051#discussion_r2400383831
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prismlauncher/package.nix b/pkgs/by-name/pr/prismlauncher/package.nix
> @@ -55,7 +55,7 @@ let
>  in
>  
>  symlinkJoin {
> -  name = "prismlauncher-${prismlauncher'.version}";
> +  inherit (prismlauncher') pname version;

`pname` shouldn't be inherited here, as the unwrapped derivation's pname includes `-unwrapped`
