From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jitsi-meet: fix infinite recursion with prosody package
Date: Mon, 11 Aug 2025 08:58:38 +0000
Message-ID: <432371.rc2266073159@nixpkgs.nixlore.dev>
In-Reply-To: <432371.patch.6f224e65ea99@nixpkgs.nixlore.dev>
References: <432371@nixpkgs.nixlore.dev> <432371.patch.6f224e65ea99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432371#discussion_r2266073159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -235,7 +235,7 @@ in
>  
>        # required for muc_breakout_rooms
>        package = lib.mkDefault (
> -        config.services.prosody.package.override {
> +        pkgs.prosody.override {

Why not options.services.prosody.package.default?
