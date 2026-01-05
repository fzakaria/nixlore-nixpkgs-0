From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nspawn-container: init a new nspawn-container profile
Date: Mon, 05 Jan 2026 14:36:50 +0000
Message-ID: <470248.rc2661722162@nixpkgs.nixlore.dev>
In-Reply-To: <470248.rc2616830859@nixpkgs.nixlore.dev>
References: <470248@nixpkgs.nixlore.dev> <470248.rc2616830859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470248#discussion_r2661722162
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
> @@ -0,0 +1,206 @@
> [...]
> +from pathlib import Path
> +
> +logger = logging.getLogger()
> +
> +
> +# Install a SIGTERM handler so all our context managers get a chance to
> +# clean up.
> +signal.signal(signal.SIGTERM, lambda _signum, _frame: sys.exit(0))

I turned the `run-nspawn` package into a true cli application, passing in the options via `lib.cli.toCommandLineShellGNU`. I hope this clears up the role of this file (and why it contains a signal handler) as well as the option passing.
