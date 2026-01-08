From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Thu, 08 Jan 2026 15:51:58 +0000
Message-ID: <478109.rc2672906194@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.6d466ecb8ede@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.6d466ecb8ede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2672906194
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -1296,3 +1409,174 @@ def switch_root(self) -> None:
> [...]
> +            Path(f"/proc/{systemd_nspawn_pid}/task/{systemd_nspawn_pid}/children")
> +            .read_text()
> +            .split()
> +        )
> +        assert len(childs) == 1, (
> +            f"Expected exactly one child process for systemd-nspawn, got {childs}"
> +        )
> +        (child,) = childs

The variable name "childs" should be "children" to follow correct English grammar. The word "child" has the irregular plural form "children".
```suggestion
        children = (
            Path(f"/proc/{systemd_nspawn_pid}/task/{systemd_nspawn_pid}/children")
            .read_text()
            .split()
        )
        assert len(children) == 1, (
            f"Expected exactly one child process for systemd-nspawn, got {children}"
        )
        (child,) = children
```
