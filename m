From: "TwoUnderscorez" <TwoUnderscorez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mfcj4540dw driver
Date: Mon, 20 Jul 2026 18:53:33 +0000
Message-ID: <483119.rc3616775811@nixpkgs.nixlore.dev>
In-Reply-To: <483119.rc3610538009@nixpkgs.nixlore.dev>
References: <483119@nixpkgs.nixlore.dev> <483119.rc3610538009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483119#discussion_r3616775811
X-GitHub-Login: TwoUnderscorez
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

> I'm pretty sure the advice about not using sed on binary files also applies to other programs primarily used for text, such as Perl. So I doubt using Perl is any better.

You're probably right, I can't find the stackoverflow thread I found this suggestion in anymore. Apparently `bbe` is the proper way to do this, let me know if you want me to use that or `sed`. I just don't think that `substituteInPlace` is a good idea because it's not a shell command so if anyone is going to have to debug this patch they're going to have a bad time.

> Adding Perl also increases the complexity of the build and the size of the build inputs. Unless some Perl + sed expert says otherwise, I'd recommend not using Perl for this.

I need to have perl in the build inputs because there are Perl  scripts that need the Perl  interpreter to run, this change will only allow me to remove Perl from `nativeBuildInputs`.

> I don't understand why you think GNU sed is special with regards to this issue.

Oh that's what they way in the stackexchange thread I linked, they list all the issues with using `sed` with binary files and they say that the GNU version of `sed` doesn't suffer from these issues.
