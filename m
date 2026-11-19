From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/amazon-image: size the image to its contents and record how to register it
Date: Thu, 19 Nov 2026 10:25:15 +0000
Message-ID: <589731.rc4627343320@nixpkgs.nixlore.dev>
In-Reply-To: <589731.rc4627235698@nixpkgs.nixlore.dev>
References: <589731@nixpkgs.nixlore.dev> <589731.rc4627235698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589731#discussion_r4627343320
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

Reason why I want at least BootMode to be an option: So that we can rename/delete `ec2.bootMode` later
