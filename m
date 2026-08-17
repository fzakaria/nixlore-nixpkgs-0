From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpkedit: 4.4.2 -> 5.0.0-beta.4
Date: Mon, 17 Aug 2026 17:06:37 +0000
Message-ID: <549738.rc3797423278@nixpkgs.nixlore.dev>
In-Reply-To: <549738.rc3797171369@nixpkgs.nixlore.dev>
References: <549738@nixpkgs.nixlore.dev> <549738.rc3797171369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549738#discussion_r3797423278
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpkedit/package.nix b/pkgs/by-name/vp/vpkedit/package.nix
> @@ -1,142 +1,208 @@
> [...]
> +  # * https://github.com/craftablescience/VPKEdit/issues/304#issuecomment-4076336179
>    postInstall = ''
> -    mkdir -p $out/lib/vpkedit/i18n
> -    mv *.qm $out/lib/vpkedit/i18n
> -    substituteInPlace $out/share/applications/vpkedit.desktop \
> -      --replace-fail "/opt/vpkedit/vpkedit" "vpkedit"
> +    mv $out/bin/vpkedit $out/bin/VPKEdit
> +    install -Dm755 ${./wrapper} $out/bin/vpkedit

I wasn't sure how or if I could do runtime conditionals with wrapProgram, and I assumed it made more sense to use a wrapper script that conditionally forces XWayland in the situations it's needed rather than using wrapProgram and always forcing it.
