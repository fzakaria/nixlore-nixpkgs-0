From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installFonts: error about woff files being present
Date: Mon, 30 Mar 2026 18:03:37 +0000
Message-ID: <504978.rc3011378732@nixpkgs.nixlore.dev>
In-Reply-To: <504978.patch.3a1d1f70cec3@nixpkgs.nixlore.dev>
References: <504978@nixpkgs.nixlore.dev> <504978.patch.3a1d1f70cec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504978#discussion_r3011378732
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/install-fonts.sh b/pkgs/build-support/setup-hooks/install-fonts.sh
> @@ -41,10 +41,27 @@ installFonts() {
>    installFont 'bdf' "$out/share/fonts/misc"
>    installFont 'otb' "$out/share/fonts/misc"
>    installFont 'psf' "$out/share/consolefonts"
> +  installFont 'conf' "$out/etc/fonts/conf.d"

```suggestion
```
While I like this idea in theory, I don't think we can assume that all conf files are font related. The hook can be used alongside any other build system (which might have its own conf files, who knows)
