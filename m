From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/xray: pick settingsFile format by extension
Date: Wed, 11 Nov 2026 06:59:52 +0000
Message-ID: <586236.rc4534902654@nixpkgs.nixlore.dev>
In-Reply-To: <586236.rc4529697323@nixpkgs.nixlore.dev>
References: <586236@nixpkgs.nixlore.dev> <586236.rc4529697323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586236#discussion_r4534902654
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261111065952.9zSGNlF9t7bjDwLSW5J0-LAgCH-u0iWOGNxHCmkE1wI@z>

> diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix
> @@ -80,6 +85,16 @@ with lib;
> [...]
> +        if cfg.settingsFile == null then
> +          "json"
> +        else
> +          findFirst (ext: hasSuffix ".${ext}" (toString cfg.settingsFile)) "json" [
> +            "yaml"
> +            "yml"
> +            "toml"
> +          ];

Thanks for the review! I kept the `.json` fallback on purpose, because strict enforcement would be a breaking change to the current default behavior.

On current master `settingsFile` is always mounted as `config.json`, so any path works as long as the content is JSON. For example `/run/agenix/xray` containing a JSON file works today. With strict extension checking it would fail at eval time after this PR, and everyone using agenix/sops-nix style secret paths without a suffix would have to rename their secrets.

The fallback keeps all existing setups working unchanged. YAML and TOML are opt-in via the extension, and a typo like `.yml.txt` is still caught by `xray -test`, since it would be parsed as JSON and fail.

If you still prefer strict enforcement, I'm happy to do it, but I think it should be a separate change with a release note.
