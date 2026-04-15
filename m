From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Hide vde switch log messages
Date: Wed, 15 Apr 2026 15:09:01 +0000
Message-ID: <509488.rc3087467249@nixpkgs.nixlore.dev>
In-Reply-To: <509488.rc3087000148@nixpkgs.nixlore.dev>
References: <509488@nixpkgs.nixlore.dev> <509488.rc3087000148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509488#discussion_r3087467249
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/vlan.py b/nixos/lib/test-driver/src/test_driver/vlan.py
> @@ -119,14 +131,25 @@ def __init__(self, nr: int, tmp_dir: Path, logger: AbstractLogger):
>  
>          # This is needed to allow systemd-nspawn containers to communicate
>          # with VMs connected to the VLAN.
> -        self.logger.info(f"creating tap interface {self.tap_name}")
> +        self.logger.debug(f"creating tap interface {self.tap_name}")
>          self.plug_process = subprocess.Popen(
>              ["vde_plug2tap", "-s", self.socket_dir, self.tap_name],
> +            stdout=subprocess.PIPE,

True. Piping stderr to stdout now and then logging all stdout on debug level.
