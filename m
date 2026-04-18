From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fmd-server: create new module
Date: Sat, 18 Apr 2026 10:40:37 +0000
Message-ID: <504348.rc3105017674@nixpkgs.nixlore.dev>
In-Reply-To: <504348.rc3005977529@nixpkgs.nixlore.dev>
References: <504348@nixpkgs.nixlore.dev> <504348.rc3005977529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504348#discussion_r3105017674
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/fmd-server.nix b/nixos/modules/services/misc/fmd-server.nix
> @@ -0,0 +1,191 @@
> [...]
> +        serviceConfig = {
> +          ExecStart = "${getExe cfg.package} serve --db-dir '${cfg.databaseDir}' --config '${config-file}'";
> +          Type = "simple";
> +          Restart = "always";
> +          User = cfg.user;
> +          Group = cfg.group;
> +
> +          ProtectProc = "invisible";

I'll add a link to the documentation, but I cannot explain why these options are there as I am not knowledgeable about systemd's API.
