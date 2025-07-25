From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xapp-thumbnailers: init at 1.2.8
Date: Fri, 25 Jul 2025 08:29:39 +0000
Message-ID: <428135.rc2230502770@nixpkgs.nixlore.dev>
In-Reply-To: <428135.rc2229860817@nixpkgs.nixlore.dev>
References: <428135@nixpkgs.nixlore.dev> <428135.rc2229860817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428135#discussion_r2230502770
X-GitHub-Login: thunze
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

Unfortunately, this fails when using Nautilus and installing the `xapp-thumbnailers` package via home-manager due to bwrap. For example:

```
Failed to launch script: bwrap: execvp xapp-ora-thumbnailer: No such file or directory
```

See #377661 for a similar issue.
