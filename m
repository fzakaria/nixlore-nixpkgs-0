From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/home-assistant: add themes support
Date: Wed, 25 Feb 2026 06:10:31 +0000
Message-ID: <441878.rc2851056906@nixpkgs.nixlore.dev>
In-Reply-To: <441878.rc2508242677@nixpkgs.nixlore.dev>
References: <441878@nixpkgs.nixlore.dev> <441878.rc2508242677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441878#discussion_r2851056906
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -142,13 +142,32 @@ let
> [...]
> +  # and the user did not already define it. This mirrors the example config
> +  # and ensures themes are loaded automatically.
> +  customThemesFrontend =
> +    if
> +      cfg.customThemes != [ ] && cfg.config != null && !(hasAttrByPath [ "frontend" "themes" ] cfg.config)
> +    then
> +      {
> +        frontend.themes = "!include_dir_merge_named themes";

The conditional keeps things non-surprising if someone already has `frontend.themes` set in their config. Unconditionally overriding it would silently drop their existing value.
