From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Sun, 08 Feb 2026 17:31:43 +0000
Message-ID: <478109.rc2779564960@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.6d466ecb8ede@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.6d466ecb8ede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2779564960
X-GitHub-Login: Ma27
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

I think that's the uptime from the host?

```
c2 # [ 1221.693935] c2 systemd[1]: Finished Apply Kernel Variables.
c1 # [ 1221.697220] c1 systemd[1]: Finished Apply Kernel Variables.
c2 # [ 1221.701794] c2 systemd[1]: Finished Create Static Device Nodes in /dev gracefully.
c12 # [ 1221.695118] c12 systemd[1]: Finished Apply Kernel Variables.
c2 # [ 1221.710961] c2 systemd[1]: Starting Flush Journal to Persistent Storage...
```

Also, this doesn't show any logs of what happened before this thread is started, correct?
