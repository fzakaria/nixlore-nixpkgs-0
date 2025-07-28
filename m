From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] waydroid-helper: various fixes
Date: Mon, 28 Jul 2025 18:14:27 +0000
Message-ID: <429140.rc2237496665@nixpkgs.nixlore.dev>
In-Reply-To: <429140.patch.43f3acb42eb4@nixpkgs.nixlore.dev>
References: <429140@nixpkgs.nixlore.dev> <429140.patch.43f3acb42eb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429140#discussion_r2237496665
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waydroid-helper/package.nix b/pkgs/by-name/wa/waydroid-helper/package.nix
> @@ -80,7 +84,11 @@ python3Packages.buildPythonApplication rec {
> [...]
>    makeWrapperArgs = [
>      "\${gappsWrapperArgs[@]}"
> -    "--prefix PATH : ${lib.makeBinPath [ fakeroot ]}"
> +    "--prefix PATH : ${lib.makeBinPath [
> +      e2fsprogs
> +      fakeroot
> +      unzip
> +    ]}"

Please make sure to use nixfmt 1.0.0
