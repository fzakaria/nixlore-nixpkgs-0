From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: drop `/dev/net/tun` requirement for vm <-> container communication
Date: Wed, 22 Apr 2026 06:29:38 +0000
Message-ID: <512268.rc3121979468@nixpkgs.nixlore.dev>
In-Reply-To: <512268.patch.7e618a9458a0@nixpkgs.nixlore.dev>
References: <512268@nixpkgs.nixlore.dev> <512268.patch.7e618a9458a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512268#discussion_r3121979468
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/vlan.py b/nixos/lib/test-driver/src/test_driver/vlan.py
> @@ -120,21 +123,26 @@ def __init__(self, nr: int, tmp_dir: Path, logger: AbstractLogger):
> [...]
>              args=(self.process.stdout, f"vde_switch[{self.nr}]"),
>              daemon=True,
>          )
>          self._stdout_thread.start()
> 
> -        # This is needed to allow systemd-nspawn containers to communicate
> +        # TODO: Only do this if necessary (it fails if we don't have pid 0 inside the sandbox).
> +        #       refs: <https://github.com/NixOS/nixpkgs/pull/511413#discussion_r3108252527>

This is why most tests are failing with these changes. I just wanted to put up a POC that shows that `nix-build -A nixosTests.nixos-test-driver.containers` *does* work without `/dev/net/tun` exposed in the build sandbox.
