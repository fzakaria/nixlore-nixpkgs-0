From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix.gc: cleanups
Date: Mon, 10 Aug 2026 00:12:49 +0000
Message-ID: <453642.rc3745773399@nixpkgs.nixlore.dev>
In-Reply-To: <453642.patch.707549ddbcd4@nixpkgs.nixlore.dev>
References: <453642@nixpkgs.nixlore.dev> <453642.patch.707549ddbcd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453642#discussion_r3745773399
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-gc.nix b/nixos/modules/services/misc/nix-gc.nix
> @@ -1,104 +1,101 @@
> [...]
> -          Add a randomized delay before each garbage collection.
> -          The delay will be chosen between zero and this value.
> -          This value must be a time span in the format specified by
> -          {manpage}`systemd.time(7)`
> -        '';
> -      };
> +  options.nix.gc = {
> +    enable = mkEnableOption "" // {

I'm not sure I agree with this rename. `nix.gc.enable` seems like you're enabling Garbage Collection as a concept, not automatic gc. Perhaps `nix.automaticGC.enable` or `nix.gc.automatic.enable` makes more sense?
