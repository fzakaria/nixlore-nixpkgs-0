From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onscripter: init at 20230825
Date: Thu, 16 Oct 2025 16:55:45 +0000
Message-ID: <451514.rc2436728759@nixpkgs.nixlore.dev>
In-Reply-To: <451514.rc2434429897@nixpkgs.nixlore.dev>
References: <451514@nixpkgs.nixlore.dev> <451514.rc2434429897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451514#discussion_r2436728759
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onscripter/package.nix b/pkgs/by-name/on/onscripter/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    # 2. Replace -llua5.1 with -llua because the former didn't work even with Lua 5.1
> +    ./fix-linux-build.patch
> +    # 1. Remove direct linker flags for macOS SDKs.
> +    # 2. Build with Lua
> +    #
> +    # ONScripter appears to depend on macOS SDKs only indirectly through SDL, so flags provided by
> +    # the sdl-config command should suffice. The existing flags also referenced the deprecated
> +    # QuickTime framework, resulting in a build failure.

The patch removes `-framework` flags instead of adding them. It was actually breaking the build because `-framework QuickTime` no longer works with newer SDKs.
