From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wordpress: add new release, drop unmaintained version, upgrade packages
Date: Fri, 29 May 2026 22:24:57 +0000
Message-ID: <523127.rc3327192435@nixpkgs.nixlore.dev>
In-Reply-To: <523127.rc3327091338@nixpkgs.nixlore.dev>
References: <523127@nixpkgs.nixlore.dev> <523127.rc3327091338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523127#discussion_r3327192435
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wordpress/generic.nix b/pkgs/servers/web-apps/wordpress/generic.nix
> @@ -8,12 +8,15 @@
> [...]
>    inherit version;
>  
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
>    src = fetchurl {
> -    url = "https://wordpress.org/${pname}-${version}.tar.gz";
> +    url = "https://wordpress.org/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";

That is true actually, didn't catch that one as this is not my package and I just added the `finalAttrs` pattern. I might want to add myself as a maintainer tho. Thanks for catching this one!
