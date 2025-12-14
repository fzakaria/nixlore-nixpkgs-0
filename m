From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nspawn-container: init a new nspawn-container profile
Date: Sun, 14 Dec 2025 08:25:46 +0000
Message-ID: <470248.rc2616830859@nixpkgs.nixlore.dev>
In-Reply-To: <470248.patch.1e3c78f75d1c@nixpkgs.nixlore.dev>
References: <470248@nixpkgs.nixlore.dev> <470248.patch.1e3c78f75d1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470248#discussion_r2616830859
X-GitHub-Login: roberth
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

This python package looks a lot like a library because of how it's used and for the lack of a `__name__ == "main"` condition.

However, this particular call is application-level concern that's not appropriate for a library to just go ahead and do.

We could either
- clarify the role of this file ("It's a script exclusive to the nspawn-container module")
- factor out a separate file for purely-library stuff (ie the rest)
- move the signal handler to the main script.

Alternatively, I may hold python code to standards that are not pythonic, in which case I should be told not to be ridiculous.
