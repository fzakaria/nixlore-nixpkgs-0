From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nspawn-container: init a new nspawn-container profile
Date: Mon, 05 Jan 2026 09:00:57 +0000
Message-ID: <470248.rc2660748943@nixpkgs.nixlore.dev>
In-Reply-To: <470248.rc2616830859@nixpkgs.nixlore.dev>
References: <470248@nixpkgs.nixlore.dev> <470248.rc2616830859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470248#discussion_r2660748943
X-GitHub-Login: jfly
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

Yeah, what I've done here is kind of weird. Another option would be to change this to *not* be a library (that is, for the `run-nspawn` package to become a true cli application). That would make some of the weirdness I'm doing with the `toPythonStr` go away.
