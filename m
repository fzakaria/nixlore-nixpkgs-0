From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyprlandPlugins.mkHyprlandPlugin: support finalAttrs through lib.extendMkDerivation; update hyprland plugins
Date: Mon, 15 Sep 2025 13:42:57 +0000
Message-ID: <443076.rc2349052835@nixpkgs.nixlore.dev>
In-Reply-To: <443076.patch.8a67c5a5baaf@nixpkgs.nixlore.dev>
References: <443076@nixpkgs.nixlore.dev> <443076.patch.8a67c5a5baaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443076#discussion_r2349052835
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hy3.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hy3.nix

I'm not sure wether it's needed, but to not break [`nix-update`](https://github.com/Mic92/nix-update), I would revert the following:

```diff
- version = "0.51.0";
+ version = "hl0.51.0";

...

- tag = "hl${finalAttrs.version}";
+ tag = finalAttrs.version;
```
