From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Mon, 16 Mar 2026 22:48:03 +0000
Message-ID: <478109.rc2943400902@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.c4c96a76e9a9@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.c4c96a76e9a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2943400902
X-GitHub-Login: Ma27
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

Considering that this got pushed after fixing up discussions and being at a point where this PR is good to go, is this intended to be on this branch?

Can't this be put into _some_ directory in the container's `/run`, I don't see how a tmpfs moutned in there is keeping us from doing that.
Also, does `/run/opengl-driver` even exist in a sandbox? If this is only thrown in via sandbox-paths this strongly looks like a hack for a hack. I'd really prefer to do this in a follow-up and submit the chunk that's good to go already.
