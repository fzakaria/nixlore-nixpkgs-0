From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Nixos test driver: Use ty and ruff instead of mypy and pyflakes on test scripts
Date: Mon, 27 Apr 2026 14:07:37 +0000
Message-ID: <509615.rc3147885066@nixpkgs.nixlore.dev>
In-Reply-To: <509615.rc3142032182@nixpkgs.nixlore.dev>
References: <509615@nixpkgs.nixlore.dev> <509615.rc3142032182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509615#discussion_r3147885066
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-script-prepend.py b/nixos/lib/test-script-prepend.py
> @@ -28,34 +38,86 @@ def __call__(
> [...]
> -        start_command: str | dict,
> -        *,
> -        name: Optional[str] = None,
> -        keep_machine_state: bool = False,
> -        **kwargs: Any, # to allow usage of deprecated keep_vm_state
> -    ) -> QemuMachine:
> +class RetryProtocol(Protocol):
> +    def __call__(self, fn: Callable, timeout_seconds: int = 900) -> None:

removed.
