From: "TwoUnderscorez" <TwoUnderscorez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mfcj4540dw driver
Date: Tue, 21 Jul 2026 06:26:36 +0000
Message-ID: <483119.rc3619907300@nixpkgs.nixlore.dev>
In-Reply-To: <483119.rc3610538009@nixpkgs.nixlore.dev>
References: <483119@nixpkgs.nixlore.dev> <483119.rc3610538009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483119#discussion_r3619907300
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

Cool, I'll replace this `sed` with `bbe`, fix everything else and push. It'll take me a few days because I want to verify that the driver will work after my modifications which is a bit cumbersome with my setup.

https://github.com/user-attachments/assets/51b8ff89-80a2-406a-a178-432b5b373b67

Here is the link.

https://unix.stackexchange.com/questions/346291/editing-binary-streams-containing-x00-bytes
