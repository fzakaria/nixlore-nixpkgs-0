From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Sun, 28 Jun 2026 16:13:03 +0000
Message-ID: <524127.rc3488163749@nixpkgs.nixlore.dev>
In-Reply-To: <524127.patch.b9a84647c1e9@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.patch.b9a84647c1e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3488163749
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -130,29 +240,83 @@ in
> [...]
> +          Type = "oneshot";
> +          RemainAfterExit = true;
> +        };
> +        path = with pkgs; [ cups ];
> +        script =
> +          let
> +            attrMap = fn: l: map fn (builtins.attrNames l);
> +            concatNL = l: lib.concatStringsSep "\n" l;

There's already [`concatLines`](https://noogle.dev/f/lib/strings/concatLines/), you should probably use that.
