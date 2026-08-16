From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hyprmod: init at 0.4.0
Date: Sun, 16 Aug 2026 15:01:43 +0000
Message-ID: <505419.rc3792040758@nixpkgs.nixlore.dev>
In-Reply-To: <505419.rc3785526095@nixpkgs.nixlore.dev>
References: <505419@nixpkgs.nixlore.dev> <505419.rc3785526095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505419#discussion_r3792040758
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprmod/package.nix b/pkgs/by-name/hy/hyprmod/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    hyprland-schema
> +    hyprland-socket
> +    hyprland-state
> +    pygobject3
> +    pygobject-stubs
> +  ];
> +
> +  # nixpkgs ships pygobject 3.54.5, upstream pyproject pins >=3.56.2

correction to my reply above: the segfault claim was wrong, and I should not have shipped it as a code comment. I generalized from one crashing file to the whole suite without checking the rest.

under `xvfb-run` the full suite passes - 899 tests, nothing disabled. the one file that did crash (`test_keyboard_layouts.py`) was dying in `GnomeDesktop.XkbInfo()` with `GLib-GIO-ERROR: No GSettings schemas are installed on the system`, because the schemas only reach the app through the wrapper, which does not exist yet at check time. exporting them in `preCheck` fixes it:

```nix
preCheck = ''
  export HOME=$(mktemp -d)
  export XDG_DATA_DIRS="\$GSETTINGS_SCHEMAS_PATH\${XDG_DATA_DIRS:+:\$XDG_DATA_DIRS}"
'';
```

so tests are enabled now rather than disabled.

*drafted with Claude Code (claude-fable-5)*
