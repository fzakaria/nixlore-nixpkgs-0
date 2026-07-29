From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nspawn-container: fix build
Date: Wed, 29 Jul 2026 22:54:04 +0000
Message-ID: <545722.rc3678569540@nixpkgs.nixlore.dev>
In-Reply-To: <545722.rc3677216518@nixpkgs.nixlore.dev>
References: <545722@nixpkgs.nixlore.dev> <545722.rc3677216518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545722#discussion_r3678569540
X-GitHub-Login: figsoda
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

#547239 

> so perhaps it's just for debugging?

that was my guess as well, i guess it doesn't hurt to keep it in?
