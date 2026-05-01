From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Nixos test driver: Use ty and ruff instead of mypy and pyflakes on test scripts
Date: Fri, 01 May 2026 20:05:47 +0000
Message-ID: <509615.rc3174966164@nixpkgs.nixlore.dev>
In-Reply-To: <509615.rc3173449354@nixpkgs.nixlore.dev>
References: <509615@nixpkgs.nixlore.dev> <509615.rc3173449354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509615#discussion_r3174966164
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

I believe this is due to `machines` being typed before: https://github.com/NixOS/nixpkgs/pull/509615/changes#diff-1135048d01377de3e046923f9a9eb0f1635c2f5975f8b382a6f4f97ea81f0391R52 ?
