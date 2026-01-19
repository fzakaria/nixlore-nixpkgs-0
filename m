From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Mon, 19 Jan 2026 08:51:38 +0000
Message-ID: <478109.rc2703807105@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2701265249@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2701265249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2703807105
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/vlan.py b/nixos/lib/test-driver/src/test_driver/vlan.py
> @@ -114,6 +117,15 @@ def __init__(self, nr: int, tmp_dir: Path, logger: AbstractLogger):
> [...]
>  
> +        # This is needed to allow systemd-nspawn containers to communicate
> +        # with VMs connected to the VLAN.
> +        self.logger.info(f"creating tap interface {self.tap_name}")
> +        self.plug_process = subprocess.Popen(
> +            ["vde_plug2tap", "-s", self.socket_dir, self.tap_name],
> +            stdout=subprocess.DEVNULL,
> +            stderr=subprocess.DEVNULL,

You're right. It doesn't do any harm if we just let it write the output to stdout and stderr. It isn't chatty at all.
