From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-dcpt720dw: init at 3.5.0-1
Date: Tue, 11 Nov 2025 21:43:16 +0000
Message-ID: <460141.rc2515921942@nixpkgs.nixlore.dev>
In-Reply-To: <460141.patch.96524407a4a1@nixpkgs.nixlore.dev>
References: <460141@nixpkgs.nixlore.dev> <460141.patch.96524407a4a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460141#discussion_r2515921942
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-dcpt720dw/package.nix b/pkgs/by-name/cu/cups-brother-dcpt720dw/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
> +      $LPDDIR/brdcpt720dwfilter
> +
> +    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
> +      $LPDDIR/brprintconf_dcpt720dw
> +
> +    wrapProgram $LPDDIR/brprintconf_dcpt720dw \
> +      --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \

```suggestion
      --set LD_PRELOAD "${lib.getLib libredirect}/lib/libredirect.so" \
```
