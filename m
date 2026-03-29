From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webeep-sync: init at 1.0.3-unstable-2024-04-30
Date: Sun, 29 Mar 2026 15:45:56 +0000
Message-ID: <501366.rc3006374428@nixpkgs.nixlore.dev>
In-Reply-To: <501366.rc3006051915@nixpkgs.nixlore.dev>
References: <501366@nixpkgs.nixlore.dev> <501366.rc3006051915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501366#discussion_r3006374428
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webeep-sync/package.nix b/pkgs/by-name/we/webeep-sync/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    electron
> +    copyDesktopItems
> +  ];
> +
> +  pnpmDeps = fetchPnpmDeps {
> +    inherit (finalAttrs) pname version src;
> +    hash = "sha256-Yrnh9634K770l9WxKS7CddkWds2fhULd3aGhsOBHBN8=";
> +    fetcherVersion = 1;

The closure size reduction with the higher `fetcherVersion` applies to `pnpmDeps`, this is only useful when building the package locally, it won't get into the final closure size:

 fetcherVersion = 1
 
 ```
 $ nix build -f . webeep-sync.pnpmDeps
 $ nix path-info -Sh ./result
 /nix/store/25rrc28090rjjq1jb4qkj12bww8fzkyv-webeep-sync-pnpm-deps        316.0M
 ```
 
 fetcherVersion = 3
 
 ```
 $ nix build -f . webeep-sync.pnpmDeps
 $ nix path-info -Sh ./result
 /nix/store/ndvpnykjl98zg4z1hr0slq1qsx57bwm6-webeep-sync-pnpm-deps         78.4M
 ```

To reduce the final closure size, I don't think there's a universal solution that works all the time. Also let's look at only the `webeep-sync`'s size for simplicity.
What I usually do is:
- run `pnpm prune` to remove dev dependencies, all the time I check this reduced the size, but now it installs extra packages which is weird: 391M -> 518M
- remove `.*ts` and `*.map` files: 391M -> 322M
- remove node modules that are big and don't look needed and test if the app still works: removing electron-wininstall, typescript, a few others and maybe even react icons: 322M -> 131M

Overall adding this will improve the package's size by 66%:
```nix

  # improve closure size
  preInstall = ''
    find -type f \( -name "*.ts" -o -name "*.map" \) -exec rm -rf {} +
    rm -rf node_modules/.pnpm/{*electron*,*typescript*,prettier*,eslint*,@babel*,react-icons*}
    # remove references to the previously deleted packages
    find node_modules packages/**/node_modules -xtype l -delete
  '';
```

After building the package I used `du -sh ./result`.
