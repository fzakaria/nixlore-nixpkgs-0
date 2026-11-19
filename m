From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/amazon-image: size the image to its contents and record how to register it
Date: Thu, 19 Nov 2026 10:15:31 +0000
Message-ID: <589731.rc4627235698@nixpkgs.nixlore.dev>
In-Reply-To: <589731.patch.2ea0dfe5723b@nixpkgs.nixlore.dev>
References: <589731@nixpkgs.nixlore.dev> <589731.patch.2ea0dfe5723b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589731#discussion_r4627235698
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
> @@ -234,13 +259,92 @@ in
> [...]
> +
> +            ImdsSupport = mkOption {
> +              type = types.nullOr (types.enum [ "v2.0" ]);
> +              default = "v2.0";
> +              description = "Set to `null` to let instances also use IMDSv1.";
> +            };
> +
> +            TpmSupport = mkOption {

We should add  `BootMode` and `Architecture`.  which are equivalent to  `system` and `boot_mode`

Once we then cut a new release of `upload-ami`we can get rid of the old fields like `system boot_mode logical_bytes` etc but for now probably gotta keep them for backward compatibility. You get what I mean?
