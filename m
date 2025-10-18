From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] various: replace `systemd.services.<name>.{script,preStart}` with `ExecStart{,Pre}`
Date: Sat, 18 Oct 2025 20:00:58 +0000
Message-ID: <448763.rc2442576526@nixpkgs.nixlore.dev>
In-Reply-To: <448763.rc2442546577@nixpkgs.nixlore.dev>
References: <448763@nixpkgs.nixlore.dev> <448763.rc2442546577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448763#discussion_r2442576526
X-GitHub-Login: h7x4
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

I have some other PRs coming up for moving things back and forth from `systemd.tmpfiles`, `*Directory` and systemd hooks (#450232 is one). For now, I think I'll just move these without editing, and then leave them to be picked up later.
