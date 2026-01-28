From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Wed, 28 Jan 2026 10:42:39 +0000
Message-ID: <478109.rc2736033728@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2720637118@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2720637118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2736033728
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -424,43 +401,400 @@ def get_unit_property(
> [...]
> +    def stop_job(self, jobname: str, user: str | None = None) -> tuple[int, str]:
> +        """
> +        Stop systemd service.
> +        """
> +        return self.systemctl(f"stop {jobname}", user)
> +
> +    def wait_for_job(self, jobname: str) -> None:
> +        self.wait_for_unit(jobname)

@jfly What was your reasoning behind adding this?

I guess it would unify the interface somewhat with `machine.start_job` (though the abstraction is very shallow). But even that method seems to be used rarely in nixpkgs tests. I see calls like

```python
machine.systemctl("start network-online.target")
machine.wait_for_unit("network-online.target")
```

much more often, since we mostly operate on the basis of systemd units, not jobs.
