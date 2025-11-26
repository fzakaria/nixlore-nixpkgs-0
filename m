From: "master-hax" <master-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [nixos/config] update default channel option
Date: Wed, 26 Nov 2025 01:33:21 +0000
Message-ID: <464800.rc2562374990@nixpkgs.nixlore.dev>
In-Reply-To: <464800.rc2559437212@nixpkgs.nixlore.dev>
References: <464800@nixpkgs.nixlore.dev> <464800.rc2559437212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464800#discussion_r2562374990
X-GitHub-Login: master-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
> @@ -18,6 +18,17 @@ let
> [...]
>  
> +  channelsFilePlaintext = pkgs.writeTextFile {
> +    name = "plaintext-channels-file";
> +    text = builtins.concatStringsSep "\n" config.system.defaultChannels;
> +  };
> +
> +  channelsFileBase64 = pkgs.runCommand "base64-encode-file" { buildInputs = [ pkgs.basez ]; } ''
> +    base64 --input="${channelsFilePlaintext}" --output="$out"

let me test this again on my device.
