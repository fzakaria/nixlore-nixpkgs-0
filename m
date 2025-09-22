From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: Add support for passing credentials
Date: Mon, 22 Sep 2025 09:26:39 +0000
Message-ID: <435886.rc2367271384@nixpkgs.nixlore.dev>
In-Reply-To: <435886.rc2300255045@nixpkgs.nixlore.dev>
References: <435886@nixpkgs.nixlore.dev> <435886.rc2300255045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435886#discussion_r2367271384
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -1101,6 +1101,93 @@ in
> [...]
> +                  ]
> +                );
> +                default = null;
> +                description = ''
> +                  Source file or derivation containing the credential data.
> +                  Either points to a file path on the host system or a nix store path.
> +                  Note that if this points to a nix store path that the credential
> +                  will also be available in the nix store which might not be desired.

Thought about it more and I feel like this is a pointless bikeshed.  Note that this only adds the credential to the host's nix store -- not the guest.

Even if we move to `.text`  then  the qemu script still ends up in the nix store with the credential embedded.

I suggest I remove the confusing description instead; or rephrase it.
