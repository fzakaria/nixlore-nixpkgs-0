From: "master-hax" <master-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [nixos/config] update default channel option
Date: Wed, 26 Nov 2025 01:44:05 +0000
Message-ID: <464800.rc2562412424@nixpkgs.nixlore.dev>
In-Reply-To: <464800.rc2559438955@nixpkgs.nixlore.dev>
References: <464800@nixpkgs.nixlore.dev> <464800.rc2559438955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464800#discussion_r2562412424
X-GitHub-Login: master-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
> @@ -18,6 +18,17 @@ let
> [...]
> +    text = builtins.concatStringsSep "\n" config.system.defaultChannels;
> +  };
> +
> +  channelsFileBase64 = pkgs.runCommand "base64-encode-file" { buildInputs = [ pkgs.basez ]; } ''
> +    base64 --input="${channelsFilePlaintext}" --output="$out"
> +  '';
> +
> +  channelsFileEncodedContent = ''${builtins.readFile channelsFileBase64}'';

makes sense - do you have any recommendations on the best way to fix it? from my side it looks like we need to do the base64 encoding within nix.
