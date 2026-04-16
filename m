From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: don't prepare sandbox environemnt outside of sandbox.
Date: Thu, 16 Apr 2026 16:10:50 +0000
Message-ID: <510559.rc3094659527@nixpkgs.nixlore.dev>
In-Reply-To: <510559.patch.73c38365527a@nixpkgs.nixlore.dev>
References: <510559@nixpkgs.nixlore.dev> <510559.patch.73c38365527a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510559#discussion_r3094659527
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
> @@ -210,6 +218,9 @@ def __enter__(self) -> "Driver":
>          return self
>  
>      def _init_nspawn_environment(self) -> None:
> +        if not in_nix_sandbox():

`_init_nspawn_environment` is only called in one place. Instead of doing this early return inside the function, it would be clearer to do it before even calling `_init_nspawn_environment`:

```nix
if in_nix_sandbox():
  _init_nspawn_environment()
```
