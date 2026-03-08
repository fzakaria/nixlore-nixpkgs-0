From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Sun, 08 Mar 2026 23:25:07 +0000
Message-ID: <478109.rc2902593241@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2779564960@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2779564960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2902593241
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -1510,6 +1510,52 @@ def _execute(
> [...]
> +            self.log(f"Error: Journal directory {journal_path} never appeared.")
> +            return
> +
> +        # 2. Start the journalctl process
> +        # Using a loop here handles cases where journalctl might exit unexpectedly
> +        while self.process.poll() is None:  # While the container is still running
> +            with subprocess.Popen(
> +                ["journalctl", "-f", "-D", journal_path, "-o", "short-monotonic"],

Yes, it seems like the complexity increase is not worth it. Let's keep this as is for now and if people open tickets for that we will be able to ask about different use cases to form a picture what's the best solution is. Not solving this right now won't create problems.
