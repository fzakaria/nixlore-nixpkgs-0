From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: keep nspawn notify socket drained after boot
Date: Thu, 25 Jun 2026 15:16:29 +0000
Message-ID: <533429.rc3475514753@nixpkgs.nixlore.dev>
In-Reply-To: <533429.patch.be55bcfa502f@nixpkgs.nixlore.dev>
References: <533429@nixpkgs.nixlore.dev> <533429.patch.be55bcfa502f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533429#discussion_r3475514753
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -1510,43 +1517,73 @@ def release(self) -> None:
> [...]
> -        try:
> -            data, _ = self.machine_sock.recvfrom(4096)
> -            msg = data.decode()
> -            for line in msg.splitlines():
> +        sock = self.machine_sock
> +        proc = self.process
> +        assert proc is not None
> +        while proc.poll() is None:

When `poll()` doesn't return None, the sockets are being closed and there's nothing to consume, right?
