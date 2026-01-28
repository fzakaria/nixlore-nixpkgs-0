From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Wed, 28 Jan 2026 14:49:21 +0000
Message-ID: <478109.rc2736998089@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2720637118@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2720637118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2736998089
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

Thanks for the quick feedback! I removed it now.
