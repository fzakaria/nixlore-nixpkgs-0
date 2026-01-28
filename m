From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Wed, 28 Jan 2026 10:30:40 +0000
Message-ID: <478109.rc2735982901@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2720604915@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2720604915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2735982901
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -424,43 +401,400 @@ def get_unit_property(
> [...]
> +        def socket_is_open(_last_try: bool) -> bool:
> +            status, _ = self.execute(f"nc {' '.join(nc_flags)} {addr}")
> +            return status == 0
> +
> +        with self.nested(
> +            f"waiting for UNIX-domain {'datagram' if is_datagram else 'stream'} on '{addr}'"
> +        ):
> +            retry(socket_is_open, timeout)

Oversight on my end! I agree. Removing it now.
