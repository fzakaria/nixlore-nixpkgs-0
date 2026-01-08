From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Thu, 08 Jan 2026 15:52:01 +0000
Message-ID: <478109.rc2672906298@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.6d466ecb8ede@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.6d466ecb8ede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2672906298
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -1296,3 +1409,174 @@ def switch_root(self) -> None:
> [...]
> +        )
> +        (child,) = childs
> +
> +        try:
> +            return int(child)
> +        except ValueError as e:
> +            raise RuntimeError(f"Failed to parse child process id {child}") from e
> +

The property returns an int, but the property name and docstring say "process". Consider renaming to "systemd_pid" or updating the return type annotation to clarify what is returned.
