From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onscripter: init at 20230825
Date: Thu, 16 Oct 2025 03:03:24 +0000
Message-ID: <451514.rc2434429897@nixpkgs.nixlore.dev>
In-Reply-To: <451514.patch.c49d51b8232e@nixpkgs.nixlore.dev>
References: <451514@nixpkgs.nixlore.dev> <451514.patch.c49d51b8232e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451514#discussion_r2434429897
X-GitHub-Login: emilazy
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

The `-framework` part of this patch should no longer be necessary, since the entire SDK is available by default these days. (Though from the sounds of it, it shouldn’t do any harm either.)
