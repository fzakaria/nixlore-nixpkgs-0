From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ollama: add vulkan acceleration option
Date: Sun, 23 Nov 2025 11:11:28 +0000
Message-ID: <463430.rc2553996061@nixpkgs.nixlore.dev>
In-Reply-To: <463430.rc2548088865@nixpkgs.nixlore.dev>
References: <463430@nixpkgs.nixlore.dev> <463430.rc2548088865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463430#discussion_r2553996061
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -196,6 +198,9 @@ in
>          }
>          // lib.optionalAttrs (cfg.rocmOverrideGfx != null) {
>            HSA_OVERRIDE_GFX_VERSION = cfg.rocmOverrideGfx;
> +        }
> +        // lib.optionalAttrs (cfg.acceleration == "vulkan") {
> +          OLLAMA_VULKAN = "1";

ok so no, it really seems to be a nixpkgs only issue: https://github.com/ollama/ollama/issues/13212#issuecomment-3567835921
