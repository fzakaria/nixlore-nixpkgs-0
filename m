From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Nixos test driver: Use ty and ruff instead of mypy and pyflakes on test scripts
Date: Fri, 01 May 2026 14:07:42 +0000
Message-ID: <509615.rc3173479271@nixpkgs.nixlore.dev>
In-Reply-To: <509615.patch.3e075f434ab4@nixpkgs.nixlore.dev>
References: <509615@nixpkgs.nixlore.dev> <509615.patch.3e075f434ab4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509615#discussion_r3173479271
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-script-prepend.py b/nixos/lib/test-script-prepend.py
> @@ -28,34 +38,86 @@ def __call__(
> [...]
> -log: AbstractLogger
> -create_machine: CreateMachineProtocol
> -run_tests: Callable[[], None]
> -join_all: Callable[[], None]
> -serial_stdout_off: Callable[[], None]
> -serial_stdout_on: Callable[[], None]
> -polling_condition: PollingConditionProtocol
> -debug: DebugAbstract

Sorry, missed it before, but `debug` is still needed, otherwise I get

```
error[unresolved-reference]: Name `debug` used when not defined0m 1/1 files 
   --> testScriptWithTypes:117:1
    |
117 | debug.breakpoint()
    | ^^^^^
    |

Found 1 diagnostic
error: builder for '/nix/store/bkhwaci80p8sfz3sp38gjxw4z5zx5jas-nixos-test-driver-misc.drv' failed with exit code 1
```

when enabling the debug hook on a test.
