From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.live-preview-nvim: init at 2025-08-17
Date: Wed, 27 Aug 2025 10:20:43 +0000
Message-ID: <437462.rc2303508805@nixpkgs.nixlore.dev>
In-Reply-To: <437462.patch.df04943b7baa@nixpkgs.nixlore.dev>
References: <437462@nixpkgs.nixlore.dev> <437462.patch.df04943b7baa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437462#discussion_r2303508805
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1794,6 +1794,20 @@ in
> [...]
> +    nvimSkipModules = [ "livepreview._spec" ];
> +    # Optional dependencies
> +    checkInputs = with self; [
> +      telescope-nvim
> +      fzf-lua
> +      mini-pick
> +      snacks-nvim
> +    ];

```suggestion
    checkInputs = with self; [
      fzf-lua
      mini-pick
      snacks-nvim
      telescope-nvim
    ];
    
    nvimSkipModules = [
      # Ignore livepreview._spec as it fails nvimRequireCheck.
      # This file runs tests on require which unfortunately fails as it attempts to require the base plugin. See https://github.com/brianhuster/live-preview.nvim/blob/5890c4f7cb81a432fd5f3b960167757f1b4d4702/lua/livepreview/_spec.lua#L25
      "livepreview._spec"
    ];
```

Nits:
- `nvimSkipModules` after `checkInputs`
- Sorted elements of `checkInputs`
- Moved comment about `livepreview._spec` in  the list
