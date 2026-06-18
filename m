From: "BenRaz123" <BenRaz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Thu, 18 Jun 2026 16:03:13 +0000
Message-ID: <524127.rc3437252808@nixpkgs.nixlore.dev>
In-Reply-To: <524127.rc3436354728@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.rc3436354728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3437252808
X-GitHub-Login: BenRaz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -53,6 +123,61 @@ in
> [...]
> +        description = ''
> +          Will regularly ensure that the given CUPS classes are configured as declared. Any manual
> +          overrides to the classes declared here will be overridden eventually. This configuration
> +          will not delete any classes that have been removed from the list. I order to list classes
> +          you can use {command}`lpstat -c`. It will list any classes without members as having a
> +          member titled `unknown`. Print jobs to empty classes will silently fail. In order to
> +          remove a class, run {command}`lpadmin -x <class name>`. Classes can still be added
> +          manually. For more on classes see <https://www.cups.org/doc/admin.html#CLASSES>, or

Yes. This code will not remove classes. This is consistent with the behavior of `hardware.printers.ensurePrinters`, which I am modeling this option after.

According to [the documentation][doc]:
> This option **will never delete** any printer, even if removed from this list. 
> ...
> Printers not listed here can still be manually configured

(emphasis mine)

It's entirely possible that this is not a good approach. In order to adopt a more idiomatic approach, a change to `hardware.printers.ensureClasses` would be needed in order to mirror the change to `hardware.printers.ensurePrinters`, a change which would be out of the scope of this PR. 

[doc]: https://search.nixos.org/options?channel=unstable&query=hardware.printers.ensurePrinters#show=option%253Ahardware.printers.ensurePrinters
