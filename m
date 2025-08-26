From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: Add support for passing credentials
Date: Tue, 26 Aug 2025 08:40:58 +0000
Message-ID: <435886.rc2300255045@nixpkgs.nixlore.dev>
In-Reply-To: <435886.patch.b44f36a96d72@nixpkgs.nixlore.dev>
References: <435886@nixpkgs.nixlore.dev> <435886.patch.b44f36a96d72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435886#discussion_r2300255045
X-GitHub-Login: flokli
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

We can do better than that, prevent this to point to a store path. See https://github.com/NixOS/nixpkgs/blob/cadd6c49eeb5c77a092c95c95390a17a571652d5/nixos/modules/services/web-apps/peertube.nix#L350-L358 for an example.
