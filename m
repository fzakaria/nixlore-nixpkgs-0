From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] prosody: 0.12.4 -> 13.0.2, fix nixos test
Date: Mon, 04 Aug 2025 16:03:13 +0000
Message-ID: <429967.rc2251930053@nixpkgs.nixlore.dev>
In-Reply-To: <429967.rc2249246009@nixpkgs.nixlore.dev>
References: <429967@nixpkgs.nixlore.dev> <429967.rc2249246009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429967#discussion_r2251930053
X-GitHub-Login: SuperSandro2000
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

I don't feel like this would be an improvement at this point 😅
