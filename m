From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: explain more accurately passthru.updateScript & r-ryantm
Date: Sun, 17 May 2026 00:13:04 +0000
Message-ID: <502056.rc3253771516@nixpkgs.nixlore.dev>
In-Reply-To: <502056.patch.235a7310bacd@nixpkgs.nixlore.dev>
References: <502056@nixpkgs.nixlore.dev> <502056.patch.235a7310bacd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502056#discussion_r3253771516
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -906,10 +906,10 @@ stdenv.mkDerivation {
>  ## Automatic package updates
>  [automatic-package-updates]: #automatic-package-updates
>  
> -Nixpkgs periodically tries to update all packages that have a `passthru.updateScript` attribute.
> +The [community bot `r-ryantm`](https://nix-community.org/update-bot/), periodically tries to update all packages in Nixpkgs. Packages that have a `passthru.updateScript` attribute make it easier for the bot to update them, but this is not required for most cases. `r-ryantm` runs the program [`nixpkgs-update`](https://nix-community.github.io/nixpkgs-update/) to find new versions of packages. To learn more about how it does it read their FAQ for Nixpkgs maintainers [here](https://nix-community.github.io/nixpkgs-update/nixpkgs-maintainer-faq/).

> make it **easier** for the bot to update them, but this is **not required**

i'm not sure, should i still add the following ? or should i avoid it because it would work anyway implicitly ?

```nix
passthru.updateScript = nix-update-script { };
```
