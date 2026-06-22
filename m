From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nspawn: skip root-only operations for `switch-to-configuration` in nspawn driver
Date: Mon, 22 Jun 2026 13:04:27 +0000
Message-ID: <533439.rc3452411146@nixpkgs.nixlore.dev>
In-Reply-To: <533439.patch.a7442b6929ee@nixpkgs.nixlore.dev>
References: <533439@nixpkgs.nixlore.dev> <533439.patch.a7442b6929ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533439#discussion_r3452411146
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nspawn-activation.nix b/nixos/tests/nspawn-activation.nix
> @@ -0,0 +1,102 @@
> [...]
> +  # `containers.<name>` => systemd-nspawn machine (vs `nodes.<name>` => QEMU).
> +  containers.machine =
> +    { pkgs, ... }:
> +    {
> +      # The NixOS test framework builds toplevels with `system.switch.enable =
> +      # false`, which omits the `switch-to-configuration` binary; enable it so
> +      # the test can drive a real activation.
> +      system.switch.enable = true;

this should be a concise one-line comment
