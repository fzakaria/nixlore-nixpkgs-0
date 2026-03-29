From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fmd-server: create new module
Date: Sun, 29 Mar 2026 10:06:08 +0000
Message-ID: <504348.rc3005977529@nixpkgs.nixlore.dev>
In-Reply-To: <504348.patch.92171f0f0236@nixpkgs.nixlore.dev>
References: <504348@nixpkgs.nixlore.dev> <504348.patch.92171f0f0236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504348#discussion_r3005977529
X-GitHub-Login: j0hax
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

I see these are all [options suggested by upstream](https://fmd-foss.org/docs/fmd-server/installation/linux#step-6-manage-with-systemd), but the below attrset is quite extensive and had me wondering what's going on before I stumbled across the documentation.

Perhaps you should include a brief comment at with the link to the documentation, explaining why the below options are here?
