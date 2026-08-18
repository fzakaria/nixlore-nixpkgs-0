From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: more discoverability for plugin type option
Date: Tue, 18 Aug 2026 00:16:00 +0000
Message-ID: <552442.rc3799840956@nixpkgs.nixlore.dev>
In-Reply-To: <552442.patch.76ad086c1d73@nixpkgs.nixlore.dev>
References: <552442@nixpkgs.nixlore.dev> <552442.patch.76ad086c1d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552442#discussion_r3799840956
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/plugin-submodule.nix b/pkgs/applications/editors/neovim/plugin-submodule.nix
> @@ -22,7 +22,7 @@ let
>        options = {
>          config = mkOption {
>            type = types.nullOr types.lines;
> -          description = "viml configuration associated with this plugin.";
> +          description = "viml or lua configuration associated with this plugin.";

suggestion (non-blocking): describe the supported configuration languages precisely

The wrapper executes `viml` and `lua` configurations differently. This wording also keeps `config` generic if more `type` values gain wrapper support.

```suggestion
          description = "Configuration associated with this plugin. The wrapper supports viml and lua according to `type`.";
```
