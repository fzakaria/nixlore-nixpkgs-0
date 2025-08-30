From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/memos: init module
Date: Sat, 30 Aug 2025 17:10:14 +0000
Message-ID: <426687.rc2312026809@nixpkgs.nixlore.dev>
In-Reply-To: <426687.rc2311871202@nixpkgs.nixlore.dev>
References: <426687@nixpkgs.nixlore.dev> <426687.rc2311871202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426687#discussion_r2312026809
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
> @@ -0,0 +1,192 @@
> [...]
> +  cfg = config.services.memos;
> +in
> +{
> +  options.services.memos = {
> +    enable = lib.mkEnableOption "Memos note-taking";
> +    package = lib.mkPackageOption pkgs "memos" { };
> +
> +    openFirewall = lib.mkEnableOption "opening the ports in the firewall";

> As this is a webapp, most of the time it will be behind a reverse proxy to be handled by something else, thus avoiding the need to open the port to the internet, as `127.0.0.1` is always permitted in the firewall.

This answers my caveat: _"at least where doing so is likely to be what most users want"_

Sounds like off-by-default is the right choice.
