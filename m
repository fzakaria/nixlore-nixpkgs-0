From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/znc: add maintainers, password tip
Date: Thu, 10 Dec 2026 13:50:55 +0000
Message-ID: <86226.rc4873332863@nixpkgs.nixlore.dev>
In-Reply-To: <86226.rc4856029649@nixpkgs.nixlore.dev>
References: <86226@nixpkgs.nixlore.dev> <86226.rc4856029649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86226#discussion_r4873332863
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/znc/default.nix b/nixos/modules/services/networking/znc/default.nix
> @@ -280,7 +286,12 @@ in
>          User = cfg.user;
>          Group = cfg.group;
>          Restart = "always";
> -        ExecStart = "${pkgs.znc}/bin/znc --foreground --datadir ${cfg.dataDir} ${escapeShellArgs cfg.extraFlags}";
> +        ExecStart = ''
> +          ${lib.getExe' pkgs.znc znc} \

Thanks, fixed. Tested this in repl and yet somehow committed wrong version.
