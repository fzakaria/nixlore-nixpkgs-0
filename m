From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxmt: init at 0.80
Date: Mon, 11 May 2026 23:38:36 +0000
Message-ID: <519111.rc3222796491@nixpkgs.nixlore.dev>
In-Reply-To: <519111.patch.33880313864c@nixpkgs.nixlore.dev>
References: <519111@nixpkgs.nixlore.dev> <519111.patch.33880313864c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519111#discussion_r3222796491
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dx/dxmt/package.nix b/pkgs/by-name/dx/dxmt/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace src/airconv/darwin/meson.build --replace-fail -lcurses -lncurses
> +
> +    sed -e "/find_program('xcrun')/d" \
> +        -e "s,metalir_generator = generator(xcrun,metalir_generator = generator(find_program('${xcode}/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/metal')," \
> +        -e "s,metallib_generator = generator(xcrun,metallib_generator = generator(find_program('${xcode}/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/metallib')," \
> +        -e "s/'-sdk', 'macosx', 'metal\(lib\)\{0,1\}', //" \
> +        -i meson.build

Can we precompile `dxmt_command.metal` offline and inject it into the build instead of depending on Xcode?
