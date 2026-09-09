From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Wed, 09 Sep 2026 19:49:22 +0000
Message-ID: <543078.rc3972402248@nixpkgs.nixlore.dev>
In-Reply-To: <543078.patch.8a8d00e90ea6@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.patch.8a8d00e90ea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r3972402248
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -1650,6 +1650,19 @@ def __init__(
>  
>          self.machine_sock_path = self.tmp_dir / f"{self.name}-nspawn.sock"
>  
> +    def wait_for_x(self, timeout: Duration = dt.timedelta(minutes=15)) -> None:

> Provide a backend-neutral implementation that probes the X root window.
> Keep QEMU's existing graphical-target check as its override.

Why do we keep QEMU's existing implementation? I don't see the value of more codepaths.
