From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: add option to set shared directory cache policy
Date: Fri, 25 Sep 2026 13:54:25 +0000
Message-ID: <563922.rc4105203441@nixpkgs.nixlore.dev>
In-Reply-To: <563922.patch.159ea64de640@nixpkgs.nixlore.dev>
References: <563922@nixpkgs.nixlore.dev> <563922.patch.159ea64de640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563922#discussion_r4105203441
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/qemu-vm-shared-directories.nix b/nixos/tests/qemu-vm-shared-directories.nix
> @@ -0,0 +1,61 @@
> [...]
> +  );
> +
> +  testScript =
> +    let
> +      pgrep = lib.getExe' pkgs.procps "pgrep";
> +    in
> +    ''
> +      import os, subprocess

We don't need subprocess. The lint fails. Remove
