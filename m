From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: keep nspawn notify socket drained after boot
Date: Thu, 25 Jun 2026 21:41:08 +0000
Message-ID: <533429.rc3477855228@nixpkgs.nixlore.dev>
In-Reply-To: <533429.rc3475514753@nixpkgs.nixlore.dev>
References: <533429@nixpkgs.nixlore.dev> <533429.rc3475514753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533429#discussion_r3477855228
X-GitHub-Login: KiaraGrouwstra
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

i added a comment there now to clarify
