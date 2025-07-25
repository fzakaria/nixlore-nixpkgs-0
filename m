From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xapp-thumbnailers: init at 1.2.8
Date: Fri, 25 Jul 2025 00:45:05 +0000
Message-ID: <428135.rc2229860817@nixpkgs.nixlore.dev>
In-Reply-To: <428135.patch.b3ad4503a867@nixpkgs.nixlore.dev>
References: <428135@nixpkgs.nixlore.dev> <428135.patch.b3ad4503a867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428135#discussion_r2229860817
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xapp-thumbnailers/package.nix b/pkgs/by-name/xa/xapp-thumbnailers/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    done
> +
> +    # Make thumbnailer binaries executable (because not all of them are), use absolute paths in thumbnailer files
> +    for format in ${lib.concatStringsSep " " thumbnailers}; do
> +      chmod +x files/usr/bin/xapp-$format-thumbnailer
> +      substituteInPlace files/usr/share/thumbnailers/xapp-$format-thumbnailer.thumbnailer \
> +        --replace-fail "TryExec=xapp-$format-thumbnailer" "TryExec=${placeholder "out"}/bin/xapp-$format-thumbnailer" \
> +        --replace-fail "Exec=xapp-$format-thumbnailer" "Exec=${placeholder "out"}/bin/xapp-$format-thumbnailer"

I think it worked without patching.
