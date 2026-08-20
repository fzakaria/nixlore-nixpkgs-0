From: "karlbeecken" <karlbeecken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/esphome: convert to new device builder
Date: Thu, 20 Aug 2026 19:41:45 +0000
Message-ID: <550245.rc3824792206@nixpkgs.nixlore.dev>
In-Reply-To: <550245.patch.b318cffd3b33@nixpkgs.nixlore.dev>
References: <550245@nixpkgs.nixlore.dev> <550245.patch.b318cffd3b33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550245#discussion_r3824792206
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/esphome.nix b/nixos/modules/services/home-automation/esphome.nix
> @@ -41,13 +57,42 @@ in
> [...]
> -      description = "esphome port";
> +      description = "ESPHome Device Builder HTTP port";
> +    };
> +
> +    remoteBuildOnly = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = "Unconditionally only run the remote build server";

I think this doesn't convey the meaning of this option well, if we take a look at the upstream help string:

https://github.com/esphome/device-builder/blob/1.6.1/esphome_device_builder/__main__.py#L275

We could say something like "Only run a headless remote build server, disable the local web dashboard"
