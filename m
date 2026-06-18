From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Thu, 18 Jun 2026 13:58:06 +0000
Message-ID: <524127.rc3436354728@nixpkgs.nixlore.dev>
In-Reply-To: <524127.patch.b9a84647c1e9@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.patch.b9a84647c1e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3436354728
X-GitHub-Login: l0b0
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

Do I understand this correctly as meaning that enabling this configuration will only ever run the code to _create and override_ classes, and it will not delete classes which are no longer in the NixOS configuration, or classes which were created manually? Isn't that counter to the declarative nature of NixOS?
