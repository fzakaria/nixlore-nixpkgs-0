From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gren: 0.6.1 -> 0.6.2
Date: Mon, 04 Aug 2025 20:59:52 +0000
Message-ID: <431013.rc2252572364@nixpkgs.nixlore.dev>
In-Reply-To: <431013.patch.6d49ba185f01@nixpkgs.nixlore.dev>
References: <431013@nixpkgs.nixlore.dev> <431013.patch.6d49ba185f01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431013#discussion_r2252572364
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gren/update.sh b/pkgs/by-name/gr/gren/update.sh
> @@ -22,3 +22,7 @@ cabal2nix 'https://github.com/gren-lang/compiler.git' --revision "${latest_versi
>  nixfmt "${backend_derivation_file}"
>  
>  echo 'Finished backend generation.'
> +
> +echo "Updating frontend to version ${latest_version}"
> +
> +nix-update gren --version "${latest_version}"

When you reach the `blob-${version}` release, the version will be incorrect, since we want to use the non-blob version for the frontend.

Btw we could also make it so that the backend also uses the non-blob tag, since it shouldn't have changed since then.

So I think you should add `latest_version=${latest_version#"blob-"}` either before the frontend version update, or right after we first define `latest_version`.

I think the latter is better, but IDK, do whatever
