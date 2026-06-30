From: "BenRaz123" <BenRaz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Tue, 30 Jun 2026 17:13:29 +0000
Message-ID: <524127.rc3500586694@nixpkgs.nixlore.dev>
In-Reply-To: <524127.rc3488146893@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.rc3488146893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3500586694
X-GitHub-Login: BenRaz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -41,7 +50,54 @@ let
> [...]
> +        printers
> +        ;
> +      classPrinters = (map getPrinters classes);
> +    in
> +    lib.lists.unique (printers ++ (lib.lists.flatten classPrinters));
> +  mkClass = name: ''
> +    lpadmin -p _tmp -v file:/dev/null
> +    lpadmin -p _tmp -c "${name}"

Fixed.
