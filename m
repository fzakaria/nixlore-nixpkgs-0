From: "M0ustach3" <M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/memos: init module
Date: Sat, 30 Aug 2025 17:08:22 +0000
Message-ID: <426687.rc2312026317@nixpkgs.nixlore.dev>
In-Reply-To: <426687.rc2311871202@nixpkgs.nixlore.dev>
References: <426687@nixpkgs.nixlore.dev> <426687.rc2311871202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426687#discussion_r2312026317
X-GitHub-Login: M0ustach3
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

I'm not a fan of, by default, opening the ports of the firewall for the service : this could lead to an uncontrolled opened port on a server if you aren't careful. As this is a webapp, most of the time it will be behind a reverse proxy to be handled by something else, thus avoiding the need to open the port to the internet, as `127.0.0.1` is always permitted in the firewall. I'm of course opened to discussion about this !
