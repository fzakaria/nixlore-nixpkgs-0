From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: add `shell_interact()` support for nspawn containers
Date: Wed, 24 Jun 2026 08:17:38 +0000
Message-ID: <512771.rc3465584079@nixpkgs.nixlore.dev>
In-Reply-To: <512771.patch.638e38563fee@nixpkgs.nixlore.dev>
References: <512771@nixpkgs.nixlore.dev> <512771.patch.638e38563fee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512771#discussion_r3465584079
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
> @@ -41,14 +41,27 @@ back into the test driver command line upon its completion. This allows
> [...]
> +
> +::: {.warning}
> +On the nspawn test driver, `shell_interact()` and the TTY-inspection helpers
> +(`get_tty_text()`, `wait_until_tty_matches()`, `dump_tty_contents()`) are
> +available only in interactive test runs: the `/dev/tty*` and `/dev/vcs*` devices
> +these helpers read do not exist in the Nix sandbox, and `shell_interact()` has
> +no terminal to attach to. Do not rely on them in the body of a test script
> +there. Using the QEMU test driver, they are available in both interactive and

I would like to avoid the terms "QEMU test driver" and "nspawn test driver" and rather use "QEMU VMs/machines" and "nspawn containers/machines". The test driver is one and the same for both. I know this might sound nit-picky but I think with the bad reputation the docs already have, we should take extra care.
