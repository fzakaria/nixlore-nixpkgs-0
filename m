From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mfcj4540dw driver
Date: Mon, 20 Jul 2026 22:57:18 +0000
Message-ID: <483119.rc3618082895@nixpkgs.nixlore.dev>
In-Reply-To: <483119.rc3610538009@nixpkgs.nixlore.dev>
References: <483119@nixpkgs.nixlore.dev> <483119.rc3610538009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483119#discussion_r3618082895
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfcj4540dw/package.nix b/pkgs/by-name/mf/mfcj4540dw/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +      --replace-fail "BR_PRT_PATH =~ " "BR_PRT_PATH = \"$out/${PRINTERS_DIR}/${MODEL}\"; #"\
> +      --replace-fail "my \$BRCONV=" "my \$BRCONV=\"$out/${LPDDIR}/br${MODEL}filter\"; #"\
> +      --replace-fail "\$PAPERINF=" "\$PAPERINF=\"$out/${INFDIR}/paperinfij2\" ;#"\
> +      --replace-fail "\$IMAGABLE=" "\$IMAGABLE=\"$out/${INFDIR}/ImagingArea\" ;#"
> +
> +    # Patching hard-coded paths in binary ELFs
> +    perl -pi -e 's|/opt/brother/Printers/|lopt/brother/Printers/|g' ${LPDDIR}/${ARCH}/br${MODEL}filter
> +    perl -pi -e 's|/opt/brother/Printers/|lopt/brother/Printers/|g' ${LPDDIR}/${ARCH}/brprintconf_${MODEL}

> Apparently `bbe` is the proper way to do this, let me know if you want me to use that or `sed`.

Sounds good; there are also other packages which use it, so it's probably the right choice here.

> I just don't think that `substituteInPlace` is a good idea because it's not a shell command so if anyone is going to have to debug this patch they're going to have a bad time.

[`substituteInPlace`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L1112-L1129) is implemented using [Bash string replacement](https://github.com/NixOS/nixpkgs/blob/fba34cb854bfa7f1601ad1f4f526ea7ba90a3200/pkgs/stdenv/generic/setup.sh#L1048), which does _not_ work with NUL characters, so it won't work for most binaries.

> > I don't understand why you think GNU sed is special with regards to this issue.
> 
> Oh that's what they way in the stackexchange thread I linked, they list all the issues with using `sed` with binary files and they say that the GNU version of `sed` doesn't suffer from these issues.

I don't see a Stack Exchange link, do you mind sharing it (or where you linked it)?
