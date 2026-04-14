From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/test-driver: use vhost-device-vsock for SSH backdoor
Date: Tue, 14 Apr 2026 11:28:35 +0000
Message-ID: <453305.rc3079090128@nixpkgs.nixlore.dev>
In-Reply-To: <453305.patch.1987c483d8ee@nixpkgs.nixlore.dev>
References: <453305@nixpkgs.nixlore.dev> <453305.patch.1987c483d8ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453305#discussion_r3079090128
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
> @@ -63,19 +64,64 @@ def pythonize_name(name: str) -> str:
> [...]
> +                self.temp_dir / f"{machine}_host.socket",
> +                cid,
> +            )
> +            for cid, machine in enumerate(machines, start=3)
> +        }
> +
> +        self.vhost_proc = subprocess.Popen(
> +            (

just a minor nitpick but we're using lists in all other Popen calls in the code.
