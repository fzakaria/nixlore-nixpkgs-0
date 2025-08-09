From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/jitsi: Add missing dependency for breakout rooms
Date: Sat, 09 Aug 2025 21:54:17 +0000
Message-ID: <429837.rc2265001258@nixpkgs.nixlore.dev>
In-Reply-To: <429837.rc2254878039@nixpkgs.nixlore.dev>
References: <429837@nixpkgs.nixlore.dev> <429837.rc2254878039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429837#discussion_r2265001258
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -231,6 +232,14 @@ in
>  
>    config = mkIf cfg.enable {
>      services.prosody = mkIf cfg.prosody.enable {
> +
> +      # required for muc_breakout_rooms
> +      package = lib.mkDefault (

whoops I tested it, but had the override in my test system
