From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-cpp: switch to RFC42-style settings
Date: Tue, 16 Jun 2026 20:35:48 +0000
Message-ID: <528626.rc3423870541@nixpkgs.nixlore.dev>
In-Reply-To: <528626.rc3413545282@nixpkgs.nixlore.dev>
References: <528626@nixpkgs.nixlore.dev> <528626.rc3413545282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528626#discussion_r3423870541
X-GitHub-Login: bachp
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

llama.cpp is quite fast moving. Keeping on top of all available options is indeed a maintenance effert, so it makes sense to expose it as a generic settings.
If certain options like `mode-preset` should be expose explicitly? I don't know and I don't have a strong oppinion here. The rename error is also quite clear what to change.

A release note entry that the llama-cpp module was switched to RFC42 style settings would be worth tough.
