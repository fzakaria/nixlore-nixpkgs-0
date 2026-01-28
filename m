From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Wed, 28 Jan 2026 14:45:38 +0000
Message-ID: <478109.rc2736981219@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2720637118@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2720637118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2736981219
X-GitHub-Login: jfly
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

I have no idea, sorry. It doesn't look like I got this from the clan folks (checking on a phone, so I'm only pretty sure about that).

Maybe I was experimenting with what exact the Machine class refactor should look like?

Is this even used anywhere? Feel free to remove it.
