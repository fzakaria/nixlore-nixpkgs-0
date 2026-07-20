From: "TwoUnderscorez" <TwoUnderscorez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mfcj4540dw driver
Date: Mon, 20 Jul 2026 18:23:09 +0000
Message-ID: <483119.rc3616593636@nixpkgs.nixlore.dev>
In-Reply-To: <483119.rc3610538009@nixpkgs.nixlore.dev>
References: <483119@nixpkgs.nixlore.dev> <483119.rc3610538009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483119#discussion_r3616593636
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

@l0b0 Please note that I'm patching binary ELFs  here, and as far as I understand, using `sed` for that is a bad practice since `sed` is intended to be used with text files. There are many cases over the internet of users documenting their problems with  using `sed` on binary files, [here](https://unix.stackexchange.com/questions/346291/editing-binary-streams-containing-x00-bytes) is one of them.

I did a quick check and it seems like the `sed` on my computer correctly patches the string (probably because it's GNU `sed` ) but I don't think we should take that risk, let me know what you think.
