From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Sun, 28 Jun 2026 15:59:17 +0000
Message-ID: <524127.rc3488146893@nixpkgs.nixlore.dev>
In-Reply-To: <524127.patch.b9a84647c1e9@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.patch.b9a84647c1e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3488146893
X-GitHub-Login: l0b0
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

Something I forgot in the original review is that user-controlled arguments could easily contain characters which as special in the shell, such as double quotes, backticks, or dollar signs, so you should probably use [`escapeShellArg`](https://noogle.dev/f/lib/strings/escapeShellArg/) for any strings controlled by the end user which are used directly in shell commands.
