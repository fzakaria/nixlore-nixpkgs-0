From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] macvim: 181 -> 182
Date: Wed, 29 Oct 2025 08:18:48 +0000
Message-ID: <455760.rc2472094032@nixpkgs.nixlore.dev>
In-Reply-To: <455760.rc2466861536@nixpkgs.nixlore.dev>
References: <455760@nixpkgs.nixlore.dev> <455760.rc2466861536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455760#discussion_r2472094032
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

It looks like we don't need `tiffutil` anymore. The only reference to it in the source anymore is in a makefile rule for building the disk image. Since we're not invoking that, we can remove it. And then `/usr/bin/qlmanage` we can just patch into the QuickLookStephen project.
