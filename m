From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracearr: init at 2.5.1
Date: Wed, 04 Feb 2026 17:47:38 +0000
Message-ID: <486972.rc2765229497@nixpkgs.nixlore.dev>
In-Reply-To: <486972.patch.09431a1de04d@nixpkgs.nixlore.dev>
References: <486972@nixpkgs.nixlore.dev> <486972.patch.09431a1de04d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486972#discussion_r2765229497
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracearr/package.nix b/pkgs/by-name/tr/tracearr/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    cp -r {node_modules,apps,packages,data} $out/share/tracearr
> +    makeWrapper ${lib.getExe nodejs} $out/bin/tracearr \
> +      --add-flags $out/share/tracearr/apps/server/dist/index.js \
> +      --set NODE_PATH "$out/share/tracearr/node_modules:$out/share/tracearr/apps/server/node_modules:$out/share/tracearr/apps/web/node_modules" \
> +      --set-default NODE_ENV production
> +    find $out/share -xtype l -delete
> +    runHook postInstall
> +  '';

Most of this should be able to be replaced with `npmInstallHook`. Then just add desired stuff to the `makeWrapperArgs` list.
