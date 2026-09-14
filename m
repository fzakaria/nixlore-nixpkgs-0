From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Mon, 14 Sep 2026 04:11:20 +0000
Message-ID: <543078.rc4002151927@nixpkgs.nixlore.dev>
In-Reply-To: <543078.rc3972402248@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.rc3972402248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4002151927
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -1650,6 +1650,19 @@ def __init__(
>  
>          self.machine_sock_path = self.tmp_dir / f"{self.name}-nspawn.sock"
>  
> +    def wait_for_x(self, timeout: Duration = dt.timedelta(minutes=15)) -> None:

There's a bug / omission in qemu wait_for_x wherein it does not confirm xauth works, and at least some tests (i3) set up xauth after calling to wait_for_x. If we switch them to xwininfo based wait, these tests break. Added a comment.
