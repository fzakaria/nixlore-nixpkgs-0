From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Nixos test driver: Use ty and ruff instead of mypy and pyflakes on test scripts
Date: Sat, 25 Apr 2026 13:09:02 +0000
Message-ID: <509615.rc3141974714@nixpkgs.nixlore.dev>
In-Reply-To: <509615.patch.18eae4ef102c@nixpkgs.nixlore.dev>
References: <509615@nixpkgs.nixlore.dev> <509615.patch.18eae4ef102c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509615#discussion_r3141974714
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/scion/freestanding-deployment/default.nix b/nixos/tests/scion/freestanding-deployment/default.nix
> @@ -141,27 +141,33 @@ in
> [...]
> -      machines = [scion01, scion02, scion03, scion04, scion05]
> +      machines: list[QemuMachine] = [scion01, scion02, scion03, scion04, scion05]
> +      vms = [
> +          m for m in machines
> +          if isinstance(m, QemuMachine)
> +      ]
> +      if len(vms) != len(machines):
> +          raise Exception("One or more machines were not of type VM")

Is the `if` and the `vms = ...` truly needed? I'd expect the type-checker to yell already if `machines: list[QemuMachine]` ever contains an nspawn machine.
