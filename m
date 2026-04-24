From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.fff-nvim: 0.5.2 -> 0.6.4
Date: Fri, 24 Apr 2026 15:04:47 +0000
Message-ID: <513088.rc3138567238@nixpkgs.nixlore.dev>
In-Reply-To: <513088.rc3138556653@nixpkgs.nixlore.dev>
References: <513088@nixpkgs.nixlore.dev> <513088.rc3138556653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513088#discussion_r3138567238
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
> @@ -59,8 +63,19 @@ let
> [...]
> -      ZIG = lib.getExe zig_0_15; # zlob requires zig
> +      ZIG = lib.getExe zig; # zlob requires zig
>      };
> +
> +    # Zig 0.16 insists on writing to its global cache even when the
> +    # zlob build.rs passes --global-cache-dir. In the nix sandbox $HOME
> +    # is /homeless-shelter (unwritable), so redirect to $TMPDIR before
> +    # the build phase runs.

preferred to use the hook now `writableTmpDirAsHomeHook`
