From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-swap: init at 0.22.0
Date: Mon, 20 Jul 2026 12:44:24 +0000
Message-ID: <543837.rc3614348220@nixpkgs.nixlore.dev>
In-Reply-To: <543837.patch.37e82f09f865@nixpkgs.nixlore.dev>
References: <543837@nixpkgs.nixlore.dev> <543837.patch.37e82f09f865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543837#discussion_r3614348220
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-swap/package.nix b/pkgs/by-name/cl/claude-swap/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  nix-update-script,
> +}:
> +python3Packages.buildPythonApplication rec {
> +  pname = "claude-swap";
> +  version = "0.22.0";
> +  pyproject = true;
> +
> +  __structuredAttrs = true;

Upstream declares `requires-python = ">=3.12"` (pyproject.toml). Without a `disabled` guard, this derivation can still be evaluated/built with older Python package sets (e.g. when overridden), leading to build/test failures that are avoidable at evaluation time.
