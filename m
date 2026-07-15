From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rtorrent: remove deprecated commands from default config
Date: Wed, 15 Jul 2026 06:39:29 +0000
Message-ID: <541947.rc3585017248@nixpkgs.nixlore.dev>
In-Reply-To: <541947.rc3582929290@nixpkgs.nixlore.dev>
References: <541947@nixpkgs.nixlore.dev> <541947.rc3582929290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541947#discussion_r3585017248
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/rtorrent.nix b/nixos/modules/services/torrent/rtorrent.nix
> @@ -217,6 +209,7 @@ in
>                ExecStart = "${cfg.package}/bin/rtorrent -n -o system.daemon.set=true -o import=${rtorrentConfigFile}";
>                RuntimeDirectory = "rtorrent";
>                RuntimeDirectoryMode = 750;
> +              LimitNOFILE = 16384;

(Hopefully) addressed in https://github.com/NixOS/nixpkgs/commit/692daeac48bce39026786e7193ae15b8e5f1b2a1
