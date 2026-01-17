From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Sat, 17 Jan 2026 16:32:10 +0000
Message-ID: <478109.rc2701265249@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.070240581077@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.070240581077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2701265249
X-GitHub-Login: Ma27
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

Is this very chatty or a precaution?
Might be useful to get actual output from it, so in case it's malfunctioning, we get bugreports with potentially relevant error messages, no?
