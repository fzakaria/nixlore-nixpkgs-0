From: "karlbeecken" <karlbeecken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/esphome: convert to new device builder
Date: Thu, 20 Aug 2026 19:39:50 +0000
Message-ID: <550245.rc3824773818@nixpkgs.nixlore.dev>
In-Reply-To: <550245.patch.b318cffd3b33@nixpkgs.nixlore.dev>
References: <550245@nixpkgs.nixlore.dev> <550245.patch.b318cffd3b33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550245#discussion_r3824773818
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/esphome.nix b/nixos/modules/services/home-automation/esphome.nix
> @@ -41,13 +57,42 @@ in
> [...]
> +      default = false;
> +      description = "Unconditionally only run the remote build server";
> +    };
> +
> +    remoteBuildAddress = mkOption {
> +      type = types.str;
> +      default = "localhost";
> +      description = "Address of the remote build server";

Why is the default localhost? The upstream default is 0.0.0.0 which makes sense as this should usually be open to other hosts connecting to this host.

https://github.com/esphome/device-builder/blob/1.6.1/esphome_device_builder/__main__.py#L253
This is used as the bind address for the remote build server that is run on the current machine
