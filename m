From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llama-cpp.service: add support for --models-dir flag
Date: Fri, 30 Jan 2026 07:53:23 +0000
Message-ID: <477593.rc2745073840@nixpkgs.nixlore.dev>
In-Reply-To: <477593.patch.653f976dd45a@nixpkgs.nixlore.dev>
References: <477593@nixpkgs.nixlore.dev> <477593.patch.653f976dd45a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477593#discussion_r2745073840
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/llama-cpp.nix b/nixos/modules/services/misc/llama-cpp.nix
> @@ -61,6 +69,13 @@ in
> [...]
>    config = lib.mkIf cfg.enable {
> +    # Enforce that either model or modelDir is set
> +    assertions = [
> +      {
> +        assertion = cfg.model != null || cfg.modelsDir != null;
> +        message = "services.llama-cpp: Either 'model' or 'modelDir' must be set.";
> +      }
> +    ];

As @teto already mentioned we could just skip this assert. This would allow more advanced use cases wher the model is specified in a differen way via `extraFlags`.
