From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Nixos test driver: Use ty and ruff instead of mypy and pyflakes on test scripts
Date: Fri, 01 May 2026 15:24:10 +0000
Message-ID: <509615.rc3173784165@nixpkgs.nixlore.dev>
In-Reply-To: <509615.rc3173449354@nixpkgs.nixlore.dev>
References: <509615@nixpkgs.nixlore.dev> <509615.rc3173449354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509615#discussion_r3173784165
X-GitHub-Login: tfc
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

interesting. it didn's build for me without making sure that these are only the specialized instances. but that was more than a week ago before the latest rebase. not sure what happened inbetween.
