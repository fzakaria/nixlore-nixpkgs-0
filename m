From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-cpp: switch to RFC42-style settings
Date: Mon, 08 Jun 2026 15:46:37 +0000
Message-ID: <528626.rc3374544482@nixpkgs.nixlore.dev>
In-Reply-To: <528626.patch.260d1c6c8158@nixpkgs.nixlore.dev>
References: <528626@nixpkgs.nixlore.dev> <528626.patch.260d1c6c8158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528626#discussion_r3374544482
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/llama-cpp.nix b/nixos/modules/services/misc/llama-cpp.nix
> @@ -2,168 +2,156 @@
> [...]
> +    (lib.mkRenamedOptionModule
> +      [ "services" "llama-cpp" "modelsDir" ]
> +      [ "services" "llama-cpp" "settings" "models-dir" ]
> +    )
> +    (lib.mkRemovedOptionModule [ "services" "llama-cpp" "modelsPreset" ] ''
> +      Using a Nix attribute set for configuring model presets is no longer
> +      supported. However, it's possible to use
> +      `settings.llama-cpp.settings.models-preset` to provide a path to an INI

Typo.
Should be `services.llama-cpp`
