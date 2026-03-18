From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Wed, 18 Mar 2026 07:48:01 +0000
Message-ID: <478109.rc2951525877@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2943400902@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2943400902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2951525877
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
> @@ -147,6 +147,15 @@ def _init_nspawn_environment(self) -> None:
> [...]
> +        # support bind mounts of the host's /run directory into the container
> +        # (under /host/run). this is useful for running CUDA code in tests,
> +        # which requires /run/opengl-driver to be present.
> +        if Path("/run").exists():
> +            # note that this is a hacky solution to the fact that
> +            # the container's "real" /run is clobbered by a tmpfs (see below)
> +            Path("/host/run").mkdir(parents=True)
> +            subprocess.run(["mount", "--bind", "/run", "/host/run"], check=True)

That’s a fair point—I agree that it might feel like a hack. I've gone ahead and removed that commit from this PR so we can keep this focused on the verified changes. I'll look into a more proper implementation in a separate follow-up.

This should be good to go now!
