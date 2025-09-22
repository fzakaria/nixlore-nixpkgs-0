From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple-sdk: clean up and improve compatibility with Swift
Date: Mon, 22 Sep 2025 00:41:10 +0000
Message-ID: <445094.rc2366473170@nixpkgs.nixlore.dev>
In-Reply-To: <445094.patch.8b9d58978473@nixpkgs.nixlore.dev>
References: <445094@nixpkgs.nixlore.dev> <445094.patch.8b9d58978473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445094#discussion_r2366473170
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/propagate-xcrun.nix b/pkgs/by-name/ap/apple-sdk/common/propagate-xcrun.nix
> @@ -40,11 +40,15 @@ self: super: {
> [...]
> +      fi
>  
>        # Include additional binutils required by some packages (such as Chromium).
>        for tool in lipo nm otool size strip; do
> -        ln -s '${darwin.binutils-unwrapped}/bin/${stdenv.cc.targetPrefix}'$tool "$toolchainsPath/usr/bin/$tool"
> +        if [ -e '${darwin.binutils-unwrapped}/bin/${stdenv.cc.targetPrefix}'$tool ]; then
> +          ln -s '${darwin.binutils-unwrapped}/bin/${stdenv.cc.targetPrefix}'$tool "$toolchainsPath/usr/bin/$tool"
> +        fi

Still kind of want to get rid of these, but 👍 to fixing the check for now.
