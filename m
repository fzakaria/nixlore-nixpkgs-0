From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sublime-merge: add aarch64-darwin support
Date: Sat, 16 May 2026 00:57:50 +0000
Message-ID: <504837.rc3251710559@nixpkgs.nixlore.dev>
In-Reply-To: <504837.patch.58955604e81e@nixpkgs.nixlore.dev>
References: <504837@nixpkgs.nixlore.dev> <504837.patch.58955604e81e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504837#discussion_r3251710559
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sublime-merge/common.nix b/pkgs/applications/version-management/sublime-merge/common.nix
> @@ -144,33 +172,47 @@ stdenv.mkDerivation rec {
> [...]
> +      ''
> +        runHook preInstall
> +
> +        mkdir -p "$out/Applications"
> +        ln -s "${binaryPackage}/Applications/Sublime Merge.app" "$out/Applications/Sublime Merge.app"
> +
> +        mkdir -p "$out/bin"
> +        ln -s "$out/Applications/Sublime Merge.app/Contents/SharedSupport/bin/smerge" "$out/bin/smerge"

I tested running `smerge` and it launched the old copy of Sublime Merge I had in my systemwide Applications directory (`/Applications/Sublime Merge.app`). If I resolve the symlink and execute the real absolute path to `smerge` that does launch the correct app. This feels like an upstream bug in that smerge uses `argv[0]` to find Sublime Merge.app but doesn't resolve any symlink at that path first, and falling back to `/Applications` probably works fine for most users as that's likely where most users have installed it to begin with, but since we're running from the store I think the right solution here is to replace the symlink with a shell script that invokes the real smerge and forwards all args. I expect this can be trivially done by using `makeWrapper` with no directives.
