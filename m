From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rtorrent: remove deprecated commands from default config
Date: Tue, 14 Jul 2026 22:04:26 +0000
Message-ID: <541947.rc3582929290@nixpkgs.nixlore.dev>
In-Reply-To: <541947.patch.692daeac48bc@nixpkgs.nixlore.dev>
References: <541947@nixpkgs.nixlore.dev> <541947.patch.692daeac48bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541947#discussion_r3582929290
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/rtorrent.nix b/nixos/modules/services/torrent/rtorrent.nix
> @@ -217,6 +209,7 @@ in
>                ExecStart = "${cfg.package}/bin/rtorrent -n -o system.daemon.set=true -o import=${rtorrentConfigFile}";
>                RuntimeDirectory = "rtorrent";
>                RuntimeDirectoryMode = 750;
> +              LimitNOFILE = 16384;

Please add as a comment why this value is set as it is currently (as described in the PR, also please add a link for upstream docs).

Also I think it is a good idea to set this as `lib.mkDefault`, since this is probably a value that may be customized by users.
