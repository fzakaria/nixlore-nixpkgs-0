From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-cpp: switch to RFC42-style settings
Date: Tue, 16 Jun 2026 14:23:00 +0000
Message-ID: <528626.rc3421506164@nixpkgs.nixlore.dev>
In-Reply-To: <528626.rc3413545282@nixpkgs.nixlore.dev>
References: <528626@nixpkgs.nixlore.dev> <528626.rc3413545282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528626#discussion_r3421506164
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/llama-cpp.nix b/nixos/modules/services/misc/llama-cpp.nix
> @@ -2,188 +2,173 @@
> [...]
> +      [ "services" "llama-cpp" "settings" "models-dir" ]
> +    )
> +    (lib.mkRemovedOptionModule [ "services" "llama-cpp" "modelsPreset" ] ''
> +      Using a Nix attribute set for configuring model presets is no longer
> +      supported. However, it's possible to use
> +      `services.llama-cpp.settings.models-preset` to provide a path to an INI
> +      file with desired options.
> +    '')


> it's trivial for the end user

It's trivial for those who are quite savvy with Nix, but for a newbie who just wants a easy way to enable it on their system, it's not so easy for them.

NixOS is already configuration generator, and can be a very convenient distro to automate things.
IMHO, this usecase was valid, and removing it was counter productive. But that's just my own opinion anyway.

As for the maintenance burden, that frankly applies to all other modules here, and for llama-cpp, I don't see their settings API changing as often, if it was, we would have probably done the same as here (removing the settings option).

As for the release notes, we could have given a heads up to the users that this option is being removed.
