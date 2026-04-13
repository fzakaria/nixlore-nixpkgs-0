From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: add option to force kvm use
Date: Mon, 13 Apr 2026 21:26:32 +0000
Message-ID: <509553.rc3075914783@nixpkgs.nixlore.dev>
In-Reply-To: <509553.rc3074716241@nixpkgs.nixlore.dev>
References: <509553@nixpkgs.nixlore.dev> <509553.rc3074716241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509553#discussion_r3075914783
X-GitHub-Login: m1-s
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

These sockets are created by the test driver. Then qemu is started in the hope that it will connect to the sockets. `socket.accept` will block until someone has connected to the sockets. If qemu fails to start however (reasons may be related to missing kvm or something else) then `socket.accept` will wait & block forever. `accept_or_fail` circumvents this by terminating the socket wait when the qemu startup fails.
