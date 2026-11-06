From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: don't fail if machine isn't ready after 60s
Date: Fri, 06 Nov 2026 15:45:54 +0000
Message-ID: <584058.rc4494371280@nixpkgs.nixlore.dev>
In-Reply-To: <584058.patch.738cd5e3a96d@nixpkgs.nixlore.dev>
References: <584058@nixpkgs.nixlore.dev> <584058.patch.738cd5e3a96d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584058#discussion_r4494371280
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -1571,7 +1571,8 @@ def accept_or_fail(sock: socket.socket, name: str) -> socket.socket:
>              assert self.process
>              sel = selectors.DefaultSelector()
>              sel.register(sock, selectors.EVENT_READ)
> -            for _ in range(60):
> +            attempts = 0

nit: could be an `itertools.count`.
