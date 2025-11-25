From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [nixos/config] update default channel option
Date: Tue, 25 Nov 2025 10:25:02 +0000
Message-ID: <464800.rc2559438955@nixpkgs.nixlore.dev>
In-Reply-To: <464800.patch.0f01e16fe035@nixpkgs.nixlore.dev>
References: <464800@nixpkgs.nixlore.dev> <464800.patch.0f01e16fe035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464800#discussion_r2559438955
X-GitHub-Login: acid-bong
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

you must not use input from derivation in nixpkgs
