From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Sat, 28 Feb 2026 15:22:29 +0000
Message-ID: <478109.rc2867563147@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.6d466ecb8ede@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.6d466ecb8ede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2867563147
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -1433,43 +1441,49 @@ def release(self) -> None:
> [...]
> +            ready_now, pid_now = self._poll_socket()
> +            if ready_now:
> +                is_ready = True
> +            if pid_now:
> +                container_pid = pid_now
> +
> +            if not (is_ready and container_pid):
> +                time.sleep(0.05)

Hmm, are there any cases where this might be hanging? E.g. because a container doesn't boot up properly?
I wonder if we want to display a warning at some point. Otherwise, this case means in the worst case that the nix-build hangs until $timeout is reached.
