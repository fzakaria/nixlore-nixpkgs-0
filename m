From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: build from source
Date: Fri, 21 Nov 2025 13:26:49 +0000
Message-ID: <442910.rc2549761636@nixpkgs.nixlore.dev>
In-Reply-To: <442910.patch.92e88666c246@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev> <442910.patch.92e88666c246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910#discussion_r2549761636
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
> @@ -1,50 +1,285 @@
> [...]
> +
> +      prePatch = ''
> +        rm Makefile
> +      '';
>  
>        postPatch = ''
>          cp ${caBundle} resources/config/ca-bundle.crt
>        '';

```suggestion
      postPatch = ''
        rm Makefile
        cp ${caBundle} resources/config/ca-bundle.crt
      '';
```
We should only use prePatch to eg fix encoding or move files into place we need for patching
