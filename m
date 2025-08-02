From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] prosody: 0.12.4 -> 13.0.2, fix nixos test
Date: Sat, 02 Aug 2025 13:10:38 +0000
Message-ID: <429967.rc2249246009@nixpkgs.nixlore.dev>
In-Reply-To: <429967.patch.e42cceb90c49@nixpkgs.nixlore.dev>
References: <429967@nixpkgs.nixlore.dev> <429967.patch.e42cceb90c49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429967#discussion_r2249246009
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

Should the config just be added here instead of creating one at `/etc/prosody`?
