From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Sun, 22 Mar 2026 22:15:26 +0000
Message-ID: <492341.rc2972173625@nixpkgs.nixlore.dev>
In-Reply-To: <492341.patch.fbe6eb952a65@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev> <492341.patch.fbe6eb952a65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#discussion_r2972173625
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
> @@ -68,6 +78,28 @@ in
> [...]
>  
>    config = mkIf cfg.enable {
> +    networking.firewall = lib.mkIf cfg.openFirewall {
> +      allowedTCPPorts =
> +        lib.optional cfg.enable 8097 # Music Assistant stream port
> +        ++ lib.optional (lib.elem "airplay" cfg.providers) 7000
> +        ++ lib.optional (lib.elem "sendspin" cfg.providers) 8927;
> +      # https://support.apple.com/en-us/103229#:~:text=49152%E2%80%93-,65535,-TCP%2C%20UDP

That is not accurate... I just tested again and LQ files play fine but HQ files use lower ports randomly, too.
