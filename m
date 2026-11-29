From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: start each nspawn container in its own cgroup
Date: Sun, 29 Nov 2026 21:33:56 +0000
Message-ID: <595168.rc4733274127@nixpkgs.nixlore.dev>
In-Reply-To: <595168.r6104907227@nixpkgs.nixlore.dev>
References: <595168@nixpkgs.nixlore.dev> <595168.r6104907227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595168#discussion_r4733274127
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -2157,6 +2155,40 @@ def _stream_journal(self) -> None:
> [...]
> +            """
> +        )
> +        return [
> +            sys.executable,
> +            "-I",
> +            "-S",
> +            "-c",
> +            move_and_exec,

Not a fan of this, both the extra process and having code inside strings. Any reason we're not using preexec_fn here? That's executed right before execve in the subproc, so the right time to create/move to a cgroup, no/
