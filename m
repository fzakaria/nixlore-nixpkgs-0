From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxmt: init at 0.80
Date: Mon, 11 May 2026 23:45:07 +0000
Message-ID: <519111.rc3222818274@nixpkgs.nixlore.dev>
In-Reply-To: <519111.rc3222796491@nixpkgs.nixlore.dev>
References: <519111@nixpkgs.nixlore.dev> <519111.rc3222796491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519111#discussion_r3222818274
X-GitHub-Login: Feyorsh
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

I agree that the Xcode dependency is not great but I think that's kind of necessary when dealing with Metal, and at least there's no runtime dependency. I could see pulling out the Metal artefacts into another derivation to make it easier to do what you describe, but that would add a decent amount of complexity to the build imo
