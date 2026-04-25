From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Nixos test driver: Use ty and ruff instead of mypy and pyflakes on test scripts
Date: Sat, 25 Apr 2026 13:57:48 +0000
Message-ID: <509615.rc3142032182@nixpkgs.nixlore.dev>
In-Reply-To: <509615.patch.3e075f434ab4@nixpkgs.nixlore.dev>
References: <509615@nixpkgs.nixlore.dev> <509615.patch.3e075f434ab4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509615#discussion_r3142032182
X-GitHub-Login: Ma27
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

For the future, I don't think it has much value to move the class defintiions around, to my knowledge there's also no lint to enforce this (in contrast to imports). The reason I'm saying this is that it makes the diff more noisy IMHO.

Not going to block on this of course, just a note.
