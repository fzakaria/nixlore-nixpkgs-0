From: "AgentElement" <AgentElement@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llama-cpp.service: add support for --models-dir flag
Date: Mon, 02 Feb 2026 01:44:56 +0000
Message-ID: <477593.rc2752249282@nixpkgs.nixlore.dev>
In-Reply-To: <477593.rc2745073840@nixpkgs.nixlore.dev>
References: <477593@nixpkgs.nixlore.dev> <477593.rc2745073840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477593#discussion_r2752249282
X-GitHub-Login: AgentElement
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

I agree, I've removed the assert.
