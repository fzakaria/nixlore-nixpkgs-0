From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-cpp: switch to RFC42-style settings
Date: Mon, 15 Jun 2026 16:59:58 +0000
Message-ID: <528626.rc3415180781@nixpkgs.nixlore.dev>
In-Reply-To: <528626.rc3413545282@nixpkgs.nixlore.dev>
References: <528626@nixpkgs.nixlore.dev> <528626.rc3413545282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528626#discussion_r3415180781
X-GitHub-Login: azahi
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

My reasoning for removing aligns with what @teto outlined in a comment on that PR: https://github.com/NixOS/nixpkgs/pull/487436#issuecomment-3861065329. I believe that it's trivial for the end user to implement passing Nix attrs if needed.

Regarding release notes: I can make a patch further elaborating on changes. Do you have any suggestions on how should I approach this?
