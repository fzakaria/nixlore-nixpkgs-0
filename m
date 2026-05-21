From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niimblue: init at 0-unstable-2026-05-04
Date: Thu, 21 May 2026 18:01:36 +0000
Message-ID: <511882.rc3283325482@nixpkgs.nixlore.dev>
In-Reply-To: <511882.rc3276749156@nixpkgs.nixlore.dev>
References: <511882@nixpkgs.nixlore.dev> <511882.rc3276749156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511882#discussion_r3283325482
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niimblue/package.nix b/pkgs/by-name/ni/niimblue/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    mkdir -p $out
> +    cp -r dist/* $out
> +    runHook postInstall
> +  '';
> +
> +  __structuredAttrs = true;
> +
> +  npmDepsHash = "sha256-6Rw6wbA6UEGboh6NYH73HyKGSv/mIyRkZoVkHjzgjm4=";

Correct, you can see other examples of `npm-lockfile-fix` in nixpkgs: https://github.com/NixOS/nixpkgs/blob/d233902339c02a9c334e7e593de68855ad26c4cb/pkgs/by-name/br/bruno/package.nix#L33 or https://github.com/NixOS/nixpkgs/blob/d233902339c02a9c334e7e593de68855ad26c4cb/pkgs/by-name/op/opencommit/package.nix#L21

`npm-lockfile-file` resolves the missing integrity attributes in the packages.lock (which there are quite a few). Example `d3-dsv`: https://github.com/MultiMote/niimblue/blob/89aed31a5162b282d2100dd2c2e3d90584153e41/package-lock.json#L1672-L1676
