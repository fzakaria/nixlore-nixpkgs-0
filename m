From: "CodedNil" <CodedNil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitmagnet: Use up to date configuration values, add restart trigger
Date: Tue, 17 Mar 2026 20:07:31 +0000
Message-ID: <483029.rc2949296993@nixpkgs.nixlore.dev>
In-Reply-To: <483029.rc2949240392@nixpkgs.nixlore.dev>
References: <483029@nixpkgs.nixlore.dev> <483029.rc2949240392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483029#discussion_r2949296993
X-GitHub-Login: CodedNil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/bitmagnet.nix b/nixos/modules/services/torrent/bitmagnet.nix
> @@ -173,7 +194,10 @@ in
>      };
>      users.groups = mkIf (cfg.group == "bitmagnet") { bitmagnet = { }; };
>      networking.firewall = mkIf cfg.openFirewall {
> -      allowedTCPPorts = [ cfg.settings.dht_server.port ];
> +      allowedTCPPorts = [
> +        cfg.settings.dht_server.port
> +        httpPort

You are right I incorrectly assumed that was required but the http server would provide that usually. Reverted
