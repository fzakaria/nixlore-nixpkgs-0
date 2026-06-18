From: "BenRaz123" <BenRaz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Thu, 18 Jun 2026 14:30:09 +0000
Message-ID: <524127.rc3436586525@nixpkgs.nixlore.dev>
In-Reply-To: <524127.rc3436277697@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.rc3436277697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3436586525
X-GitHub-Login: BenRaz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -41,7 +41,77 @@ let
> [...]
> +  mkArg = k: v: { inherit k v; };
> +  mkArgs =
> +    args:
> +    lib.pipe args [
> +      (lib.lists.filter ({ k, v }: k != null && v != null))
> +      (map ({ k, v }: "-${k} \"${v}\""))
> +      (lib.concatStringsSep " ")
> +    ];

Thank you for reviewing my PR! I totally agree that using `lpAdmin` and `mkArg` makes the code less simple and readable. Should I fix this in a seperate commit or squash the changes into the main commit?
