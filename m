From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mfcj4540dw driver
Date: Sun, 19 Jul 2026 12:26:44 +0000
Message-ID: <483119.rc3610543718@nixpkgs.nixlore.dev>
In-Reply-To: <483119.patch.dff6df4a8e03@nixpkgs.nixlore.dev>
References: <483119@nixpkgs.nixlore.dev> <483119.patch.dff6df4a8e03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483119#discussion_r3610543718
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfcj4540dw/package.nix b/pkgs/by-name/mf/mfcj4540dw/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +      --replace-fail "PRINTER =~" "PRINTER = \"${MODEL}\"; #" \
> +      --replace-fail "\$DEBUG=0;" "\$DEBUG=${debugLvl};" \
> +      --replace-fail 'my $LPDFILTER   =$basedir."lpd/filter_".$PRINTER;' 'my $LPDFILTER   =$basedir."/lpd/filter_".$PRINTER;'
> +
> +    substituteInPlace $WRAPPER \
> +      --replace-fail "\`cp " "\`cp -p " \
> +      --replace-fail "\$TEMPRC\`" "\$TEMPRC; chmod a+rw \$TEMPRC\`" \
> +      --replace-fail "\`mv " "\`cp -p "

Why not use a single command for all the replacements? That is:


```suggestion
    substituteInPlace $WRAPPER \
      --replace-fail "basedir =~" "basedir = \"$out/${PRINTERS_DIR}/${MODEL}\"; #" \
      --replace-fail "PRINTER =~" "PRINTER = \"${MODEL}\"; #" \
      --replace-fail "\$DEBUG=0;" "\$DEBUG=${debugLvl};" \
      --replace-fail 'my $LPDFILTER   =$basedir."lpd/filter_".$PRINTER;' 'my $LPDFILTER   =$basedir."/lpd/filter_".$PRINTER;'
      --replace-fail "\`cp " "\`cp -p " \
      --replace-fail "\$TEMPRC\`" "\$TEMPRC; chmod a+rw \$TEMPRC\`" \
      --replace-fail "\`mv " "\`cp -p "
```
