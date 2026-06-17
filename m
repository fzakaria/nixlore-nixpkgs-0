From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xquartz: Fix (nontrusted) X forwarding and crashloop
Date: Wed, 17 Jun 2026 06:05:24 +0000
Message-ID: <532397.rc3425930286@nixpkgs.nixlore.dev>
In-Reply-To: <532397.patch.e53453bc1bb2@nixpkgs.nixlore.dev>
References: <532397@nixpkgs.nixlore.dev> <532397.patch.e53453bc1bb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532397#discussion_r3425930286
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
> @@ -245,6 +245,8 @@ stdenv.mkDerivation {
>        --replace "${xinit}" "$out" \
>        --replace "${xorg-server}" "$out" \
>        --replace "eval xinit" "eval $out/bin/xinit" \
> +      --replace '"xauth"' "${lib.getExe xauth}" \
> +      --replace "xauth " '"$xauth" ' \
>        --replace "sysclientrc=/etc/X11/xinit/xinitrc" "sysclientrc=$out/etc/X11/xinit/xinitrc"

```suggestion
      --replace-fail "sysclientrc=/etc/X11/xinit/xinitrc" "sysclientrc=$out/etc/X11/xinit/xinitrc"
```
