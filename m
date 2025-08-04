From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] prosody: 0.12.4 -> 13.0.2, fix nixos test
Date: Mon, 04 Aug 2025 05:17:14 +0000
Message-ID: <429967.rc2250422366@nixpkgs.nixlore.dev>
In-Reply-To: <429967.rc2249246009@nixpkgs.nixlore.dev>
References: <429967@nixpkgs.nixlore.dev> <429967.rc2249246009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429967#discussion_r2250422366
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -989,12 +972,14 @@ in
> [...]
>            User = cfg.user;
>            Group = cfg.group;
> -          Type = "forking";
> +          Type = "simple";
>            RuntimeDirectory = [ "prosody" ];
>            PIDFile = "/run/prosody/prosody.pid";
> -          ExecStart = "${cfg.package}/bin/prosodyctl start";
> +          ExecStart = "${lib.getExe cfg.package} -F";

Ejabberd does it (so I go & `systemctl cat` to get the config). Not saying it is right or wrong.
