From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Mon, 23 Mar 2026 00:55:03 +0000
Message-ID: <492341.rc2972386358@nixpkgs.nixlore.dev>
In-Reply-To: <492341.patch.fbe6eb952a65@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev> <492341.patch.fbe6eb952a65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#discussion_r2972386358
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
> @@ -68,6 +78,31 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> +    networking.firewall = lib.mkIf cfg.openFirewall {
> +      allowedTCPPorts =
> +        lib.optional cfg.enable 8097 # Music Assistant stream port

what is the "stream port"?
