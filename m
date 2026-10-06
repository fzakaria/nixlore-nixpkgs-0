From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retrom,retrom-service: init at 0.8.4
Date: Tue, 06 Oct 2026 13:26:52 +0000
Message-ID: <516038.rc4195830126@nixpkgs.nixlore.dev>
In-Reply-To: <516038.patch.13054d98adf1@nixpkgs.nixlore.dev>
References: <516038@nixpkgs.nixlore.dev> <516038.patch.13054d98adf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516038#discussion_r4195830126
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/retrom-service/package.nix b/pkgs/by-name/re/retrom-service/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +    rm -f pnpm-workspace.yaml pnpm-lock.yaml
> +    popd
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/share
> +    cp -r web $out/share/retrom
> +  '';

```suggestion
  '';

  postInstall = ''
    mkdir -p $out/share/retrom
    cp -r packages/client-web/dist $out/share/retrom/
  '';
```

The service only serves `$RETROM_WEB_DIR/dist` (`rest-service/src/web.rs`) and never runs Node, so I think the `pnpm install --prod` step and the extra copied files aren't needed. Copying `packages/client-web/dist` to `$out/share/retrom/dist` should be enough and would drop `node_modules` from the closure, along with the `pnpm#5315` workaround.
