From: "LuckShiba" <LuckShiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dms-greeter: init at 1.6.0
Date: Sat, 25 Jul 2026 05:06:07 +0000
Message-ID: <545231.rc3649489675@nixpkgs.nixlore.dev>
In-Reply-To: <545231.patch.bef1d9e91834@nixpkgs.nixlore.dev>
References: <545231@nixpkgs.nixlore.dev> <545231.patch.bef1d9e91834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545231#discussion_r3649489675
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dms-greeter/package.nix b/pkgs/by-name/dm/dms-greeter/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  # the binary, minus dev-only files. The flake src excludes
> +  # submodule content, so the DankCommon symlink is replaced with
> +  # the pinned dank-qml-common input.
> +  postPatch = ''
> +    rm -rf core/internal/shellembed/dist
> +    cp -r quickshell core/internal/shellembed/dist
> +    rm -f core/internal/shellembed/dist/DankCommon
> +    cp -r ${dank-qml-common}/DankCommon core/internal/shellembed/dist/DankCommon

Here we don't really need to change the dank-qml-common given that "The flake src excludes submodule content" is not a thing in here. My suggestion is to instead, then, just use the `make -C core sync-shell` directly.
