From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] harbor: init at 0.20.0
Date: Sun, 26 Jul 2026 09:35:19 +0000
Message-ID: <545885.rc3652195151@nixpkgs.nixlore.dev>
In-Reply-To: <545885.patch.f1da06935716@nixpkgs.nixlore.dev>
References: <545885@nixpkgs.nixlore.dev> <545885.patch.f1da06935716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545885#discussion_r3652195151
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/harbor-langsmith/default.nix b/pkgs/development/python-modules/harbor-langsmith/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  dependencies = [ requests ] ++ lib.optionals propagateHarbor [ harbor ];
> +
> +  nativeCheckInputs = [
> +    langsmith
> +    pytest-asyncio
> +    pytestCheckHook
> +  ];

`harbor` enables `harbor-langsmith` via `(harbor-langsmith.override { propagateHarbor = false; })`, but `harbor-langsmith` currently adds `harbor` as a direct derivation input when `propagateHarbor = false` (`buildInputs = ... [ harbor ]`). That creates a cyclic dependency (harbor -> harbor-langsmith -> harbor) and will make `harbor` with `langsmithSupport = true` unbuildable. Drop the `harbor` input when `propagateHarbor = false` (and gate checks accordingly) so the plugin can be bundled into Harbor without depending on Harbor itself.
