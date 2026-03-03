From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Tue, 03 Mar 2026 16:06:03 +0000
Message-ID: <478109.rc2879156047@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2867604744@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2867604744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2879156047
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -1296,3 +1371,248 @@ def switch_root(self) -> None:
> [...]
> +            env={},
> +            timeout=timeout,
> +            stdout=subprocess.PIPE,
> +            text=True,
> +        )
> +        return (cp.returncode, cp.stdout)
> +
> +    def _stream_journal(self) -> None:

This looks like the error occurs during shutdown of the container, doesn't it?
We assert `self.process` being not `None` on starting the journal stream. So journal streaming doesn't handle it well if the container is terminated (and `self.process` becomes `None` outside the journal thread).

I added a commit to make journal streaming more thread-safe.
