From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] macvim: 181 -> 182
Date: Mon, 27 Oct 2025 19:50:11 +0000
Message-ID: <455760.rc2466895265@nixpkgs.nixlore.dev>
In-Reply-To: <455760.rc2466861536@nixpkgs.nixlore.dev>
References: <455760@nixpkgs.nixlore.dev> <455760.rc2466861536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455760#discussion_r2466895265
X-GitHub-Login: lilyball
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

I haven't looked in a while but I think both are invoked during the build and so need to be available. I don't know if there's any nixpkgs version of tiffutil though?

I considered trying to do something like that to find Xcode, I forget why I didn't go that route. I suppose I could try to split the difference and have a null-by-default xcode arg where I use `xcode-select` to find it, but overriding the arg uses that instead, to let users opt in to using the `darwin.xcode_*` packages?

For `ibtool`, I expect Xcode falls back to its own embedded developer tools. I do know that the shell script build phases actually run with, IIRC it's `/Applications/Xcode.app/Contents/Developer/usr/bin` prepended to the PATH, so the invocation of `make` in there actually runs Xcode's older version of gnumake.

I picked the name for the argument that provides Xcode based off of looking at that compose-xcodewrapper file. And I figured that anyone that wants to can pass a `darwin.xcode_*` derivation if they want to. But I don't want to install Xcode into my nix store so I haven't tried doing that myself.
