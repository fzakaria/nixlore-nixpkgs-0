From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] harbor: init at 0.20.0
Date: Sun, 26 Jul 2026 09:35:19 +0000
Message-ID: <545885.rc3652195160@nixpkgs.nixlore.dev>
In-Reply-To: <545885.patch.f1da06935716@nixpkgs.nixlore.dev>
References: <545885@nixpkgs.nixlore.dev> <545885.patch.f1da06935716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545885#discussion_r3652195160
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/harbor-atif2otel/default.nix b/pkgs/development/python-modules/harbor-atif2otel/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  optional-dependencies.plugin = [ harbor ];
> +
> +  nativeCheckInputs = [
> +    harbor
> +    pytest-asyncio
> +    pytestCheckHook
> +  ];

Including `harbor` in `nativeCheckInputs` creates a cyclic dependency when `harbor` is built with `atif2otelSupport = true` (harbor -> harbor-atif2otel -> harbor). Since Harbor is only an optional extra here, the plugin package should not depend on Harbor for its build/tests by default.
