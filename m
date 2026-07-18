From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latexml-oxide: init at 0.7.6
Date: Sat, 18 Jul 2026 20:45:11 +0000
Message-ID: <543239.rc3609162972@nixpkgs.nixlore.dev>
In-Reply-To: <543239.patch.c0aa3eaf3959@nixpkgs.nixlore.dev>
References: <543239@nixpkgs.nixlore.dev> <543239.patch.c0aa3eaf3959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543239#discussion_r3609162972
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/latexml-oxide/package.nix b/pkgs/by-name/la/latexml-oxide/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  prePatch = ''
> +    patch -d "$cargoDepsCopy/source-registry-0/latexml_engine-0.5.0" -p1 < "${./dumps-in-share.patch}"
> +  '';
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    texliveBasic

```suggestion
    texliveBasic
    rustPlatform.bindgenHook
```
Sorry to flip-flop on you (I'm no rustacean), but once the original bindgen error went away, it started complaining about bindgen not being able to compile `libxml`.  Looking at it a little closer, we don't need the `LIBCLANG_PATH` variable at all- we just need this hook, which will take care of all the bindgen stuff (like in [`pkgs.hurl`](https://github.com/NixOS/nixpkgs/blob/293d6abedf0478e681a4dfcfcb35b30fc796a32f/pkgs/by-name/hu/hurl/package.nix#L30)).
