From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nspawn-container: fix build
Date: Wed, 29 Jul 2026 18:52:33 +0000
Message-ID: <545722.rc3677216518@nixpkgs.nixlore.dev>
In-Reply-To: <545722.patch.503d46170d6f@nixpkgs.nixlore.dev>
References: <545722@nixpkgs.nixlore.dev> <545722.patch.503d46170d6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545722#discussion_r3677216518
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
> @@ -216,7 +209,11 @@ def print_pid() -> None:
>                  init,
>                  *cmdline,
>              ],
> -            preexec_fn=print_pid,
> +        )
> +        print(
> +            f"systemd-nspawn's PID is {cp.pid}",
> +            # Need to flush stdout before systemd-nspawn gets exec-ed.

Given that we're now running this in the parent process rather than the child process, this comment is now bit-rotted.

I don't remember why this print event exists. As far as I can tell from my phone, nothing else is reading it, so perhaps it's just for debugging?
