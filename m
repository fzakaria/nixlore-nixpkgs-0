From: "jtrrll" <jtrrll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: use timedelta for timeouts and durations
Date: Fri, 31 Jul 2026 15:03:03 +0000
Message-ID: <542374.rc3691340713@nixpkgs.nixlore.dev>
In-Reply-To: <542374.rc3689606671@nixpkgs.nixlore.dev>
References: <542374@nixpkgs.nixlore.dev> <542374.rc3689606671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542374#discussion_r3691340713
X-GitHub-Login: jtrrll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -478,12 +486,14 @@ def fail(self, *commands: str, timeout: int | None = None) -> str:
> [...]
> +        self, command: str, timeout: Duration = dt.timedelta(minutes=15)
> +    ) -> str:
>          """
>          Repeat a shell command with 1-second intervals until it succeeds.
>          Has a default timeout of 900 seconds which can be modified, e.g.
> -        `wait_until_succeeds(cmd, timeout=10)`. See `execute` for details on
> -        command execution.
> +        `wait_until_succeeds(cmd, timeout=dt.timedelta(seconds=10))`. See `execute`

Swapped this inline code with a syntax-highlighted code block that includes the import statement
