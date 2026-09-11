From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcan-wrapped: add license
Date: Fri, 11 Sep 2026 06:07:34 +0000
Message-ID: <562115.rc3986372971@nixpkgs.nixlore.dev>
In-Reply-To: <562115.patch.90438ba47781@nixpkgs.nixlore.dev>
References: <562115@nixpkgs.nixlore.dev> <562115.patch.90438ba47781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562115#discussion_r3986372971
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arcan/wrapper.nix b/pkgs/by-name/ar/arcan/wrapper.nix
> @@ -25,6 +25,8 @@ symlinkJoin {
>          --set ARCAN_SCRIPTPATH "${placeholder "out"}/share/arcan/scripts/"
>      done
>    '';
> +
> +  meta.license = arcan.meta.license;

This makes sense, but how about we also add the other meta attributes?

```suggestion
  meta = arcan.meta // {
    description = arcan.meta.description;
  };
```

If you're wondering why we're re-defining description, it's so we get a correct [`meta.position`](https://github.com/NixOS/nixpkgs/blob/d6524aaca2ff07876657ae2b323f24be4874944b/pkgs/stdenv/generic/make-derivation.nix#L933-L941), else it will point to the unwrapped file.
