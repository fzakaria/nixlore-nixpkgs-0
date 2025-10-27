From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] macvim: 181 -> 182
Date: Mon, 27 Oct 2025 19:37:04 +0000
Message-ID: <455760.rc2466861536@nixpkgs.nixlore.dev>
In-Reply-To: <455760.patch.7076369fd7e9@nixpkgs.nixlore.dev>
References: <455760@nixpkgs.nixlore.dev> <455760.patch.7076369fd7e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455760#discussion_r2466861536
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
> @@ -11,51 +11,48 @@
> [...]
>    # Some of these we could patch into the relevant source files (such as xcodebuild and
>    # qlmanage) but some are used by Xcode itself and we have no choice but to put them in PATH.
>    # Symlinking them in this way is better than just putting all of /usr/bin in there.
>    buildSymlinks = runCommand "macvim-build-symlinks" { } ''
>      mkdir -p $out/bin
> -    ln -s /usr/bin/xcrun /usr/bin/xcodebuild /usr/bin/tiffutil /usr/bin/qlmanage $out/bin
> +    ln -s ${lib.escapeShellArg xcodebuildPath} /usr/bin/tiffutil /usr/bin/qlmanage $out/bin
>    '';

Are `tiffutil` and `qlmanage` still necessary with this hack?

You could do `DEVELOPER_DIR= /usr/bin/xcrun --find xcodebuild` instead of hardcoding the path. That would have to be in the main derivation with the `sandboxProfile`, though.

I am wondering how all this actually manages to find `ibtool(1)`, given our developer directory doesn’t use it. I suspect some parts of the build are actually using the global developer directory still. Unless it doesn’t actually use `ibtool(1)`? But I see `.xib` files in the repository…

FWIW, `pkgs/development/mobile/xcodeenv/compose-xcodewrapper.nix` and adjacent files have some comparable gross hacks for this stuff, intended for iOS builds.

It’s tempting to say that this could be e.g. `withXcodePath ? "${darwin.xcode_12_0_1}"` so that it can work entirely within the Nix store, and then downstream users override it if they want to use their impure Xcode. That could also be used to inject the right paths into the sandbox profile. Still, it’s probably not worth all the effort, if Swift Build will work here soon. Though I assume we’ll still need `ibtool(1)`, which will be equivalent to getting a whole Xcode unless https://github.com/viraptor/ibtool is sufficient…
