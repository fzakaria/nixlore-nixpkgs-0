From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: document systemd-nspawn test containers
Date: Wed, 14 Jan 2026 08:25:57 +0000
Message-ID: <479968.rc2689451865@nixpkgs.nixlore.dev>
In-Reply-To: <479968.patch.4e91a4a0f3cf@nixpkgs.nixlore.dev>
References: <479968@nixpkgs.nixlore.dev> <479968.patch.4e91a4a0f3cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479968#discussion_r2689451865
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -558,114 +898,45 @@ def shell_interact(self, address: str | None = None) -> None:
> [...]
> +        assert self.shell
> +        try:
> +            subprocess.run(
> +                ["socat", address, f"FD:{self.shell.fileno()}"],
> +                pass_fds=[self.shell.fileno()],
> +            )
> +            # allow users to cancel this command without breaking the test
> +        except KeyboardInterrupt:

'except' clause does nothing but pass and there is no explanatory comment.
```suggestion
        except KeyboardInterrupt:
            # Intentionally ignore Ctrl-C so that cancelling this interactive shell
            # session does not cause the enclosing test to fail.
```
