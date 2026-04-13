From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: add option to force kvm use
Date: Mon, 13 Apr 2026 17:30:48 +0000
Message-ID: <509553.rc3074716241@nixpkgs.nixlore.dev>
In-Reply-To: <509553.patch.5f5734db9d73@nixpkgs.nixlore.dev>
References: <509553@nixpkgs.nixlore.dev> <509553.patch.5f5734db9d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509553#discussion_r3074716241
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -1225,8 +1225,29 @@ def create_socket(path: Path) -> socket.socket:
>              self.shell_path,
>              allow_reboot,
>          )
> -        self.monitor, _ = monitor_socket.accept()
> -        self.shell, _ = shell_socket.accept()
> +
> +        def accept_or_fail(sock: socket.socket, name: str) -> socket.socket:

it seems like this is not necessary as we are not going to start qemu anyway if there's no kvm/hvf or is that predicate flaky? if this exception here works well and explains waht's wrong, then we would not need the rest of the kvm/hvf checks?
