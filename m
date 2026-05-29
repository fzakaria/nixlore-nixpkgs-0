From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wordpress: add new release, drop unmaintained version, upgrade packages
Date: Fri, 29 May 2026 21:53:31 +0000
Message-ID: <523127.rc3327091338@nixpkgs.nixlore.dev>
In-Reply-To: <523127.patch.18efcbed8d98@nixpkgs.nixlore.dev>
References: <523127@nixpkgs.nixlore.dev> <523127.patch.18efcbed8d98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523127#discussion_r3327091338
X-GitHub-Login: SuperSandro2000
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

```suggestion
    url = "https://wordpress.org/wordpress-${finalAttrs.version}.tar.gz";
```
this is an anti pattern as any other string is most likley not wanted here
