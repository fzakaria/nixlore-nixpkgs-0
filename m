From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crash-utility: init at 9.0.2
Date: Mon, 15 Jun 2026 04:09:34 +0000
Message-ID: <531858.rc3410985696@nixpkgs.nixlore.dev>
In-Reply-To: <531858.patch.1c0f094ea2cd@nixpkgs.nixlore.dev>
References: <531858@nixpkgs.nixlore.dev> <531858.patch.1c0f094ea2cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531858#discussion_r3410985696
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crash-utility/package.nix b/pkgs/by-name/cr/crash-utility/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +      --replace-fail 'INSTALLDIR=''${DESTDIR}/usr/bin' "INSTALLDIR=$out/bin"
> +
> +    substituteInPlace gdb-16.2.patch \
> +      --replace-fail "/bin/cat" "cat"
> +  '';
> +
> +  makeFlags = [
> +    "RPMPKG=${finalAttrs.pname}-${finalAttrs.version}"

Please inline pname here.
