From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opera: init at 121.0.5600.50
Date: Wed, 03 Sep 2025 11:16:41 +0000
Message-ID: <439788.rc2318645014@nixpkgs.nixlore.dev>
In-Reply-To: <439788.patch.513c4f61b0db@nixpkgs.nixlore.dev>
References: <439788@nixpkgs.nixlore.dev> <439788.patch.513c4f61b0db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439788#discussion_r2318645014
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opera/package.nix b/pkgs/by-name/op/opera/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +    cp -r usr $out
> +    cp -r usr/share $out/share
> +    # we already using QT6, autopatchelf wants to patch this as well
> +    rm $out/usr/lib/x86_64-linux-gnu/opera/libqt5_shim.so
> +    ln -s $out/usr/bin/opera $out/bin/opera
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
`with` before attrsets (especially `with lib`) was used and abused to death and is now frowned upon
