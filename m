From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retrom,retrom-service: init at 0.8.4
Date: Tue, 06 Oct 2026 13:24:31 +0000
Message-ID: <516038.rc4195805306@nixpkgs.nixlore.dev>
In-Reply-To: <516038.patch.13054d98adf1@nixpkgs.nixlore.dev>
References: <516038@nixpkgs.nixlore.dev> <516038.patch.13054d98adf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516038#discussion_r4195805306
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/retrom/package.nix b/pkgs/by-name/re/retrom/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    # See https://github.com/nrwl/nx/issues/22445
> +    faketty pnpm nx build:desktop retrom-client-web
> +  '';
> +
> +  passthru.updateScript = {
> +    command = [ ./update.sh ];
> +    supportedFeatures = [ "commit" ];
> +  };

```suggestion
  passthru.updateScript = nix-update-script { };
```

I tried downgrading the package with `nix-update retrom --version 0.8.3` in my local setup, using the plain `nix-update-script` and it worked. It used the old hashes for the previous version. For good measure I then reapplied `nix-update retrom --version 0.8.4` and got the new hashes back again!

Is there any other benefit in keeping the custom update.sh script for updating? Otherwise we would save quite a lot of complexity!

If for some reason it doesn't detect something like `pnpmDeps`, you can always add something along the lines of
```nix
passthru.updateScript = nix-update-script {
  extraArgs = [ "--custom-dep" "pnpmDeps" ];
};
```
But like I said, just having a plain `passthru.updateScript = nix-update-script { };` worked for me! Also, adding the `--custom-dep` argument would trigger the update hash twice, so in this example `pnpmDeps` would be calculated twice!
