From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qBittorrent: add configFile option
Date: Wed, 21 Oct 2026 13:15:38 +0000
Message-ID: <545150.rc4337252122@nixpkgs.nixlore.dev>
In-Reply-To: <545150.patch.efb8403c4bae@nixpkgs.nixlore.dev>
References: <545150@nixpkgs.nixlore.dev> <545150.patch.efb8403c4bae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545150#discussion_r4337252122
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
> @@ -148,6 +157,13 @@ in
>      };
>    };
>    config = mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = !(cfg.configFile != null && cfg.serverConfig != { });

What about `==null || == {}` would be easier to read/reason about.
