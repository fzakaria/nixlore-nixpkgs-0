From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] various: replace `systemd.services.<name>.{script,preStart}` with `ExecStart{,Pre}`
Date: Sat, 18 Oct 2025 18:30:26 +0000
Message-ID: <448763.rc2442546577@nixpkgs.nixlore.dev>
In-Reply-To: <448763.patch.74605cd61186@nixpkgs.nixlore.dev>
References: <448763@nixpkgs.nixlore.dev> <448763.patch.74605cd61186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448763#discussion_r2442546577
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/syslog-ng.nix b/nixos/modules/services/logging/syslog-ng.nix
> @@ -79,14 +79,14 @@ in
> [...]
>        wantedBy = [ "multi-user.target" ];
>        after = [ "multi-user.target" ]; # makes sure hostname etc is set
>        serviceConfig = {
>          Type = "notify";
>          PIDFile = pidFile;
>          StandardOutput = "null";
>          Restart = "on-failure";
> +        ExecStartPre = "${lib.getExe' pkgs.coreutils "mkdir"} -p /var/syslog-ng /run/syslog-ng";

Can this use `systemd.tmpfiles` instead?
