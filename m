From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbit-manage: init module
Date: Sat, 06 Jun 2026 20:52:45 +0000
Message-ID: <495731.rc3368217359@nixpkgs.nixlore.dev>
In-Reply-To: <495731.rc3367325290@nixpkgs.nixlore.dev>
References: <495731@nixpkgs.nixlore.dev> <495731.rc3367325290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495731#discussion_r3368217359
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbit-manage.nix b/nixos/modules/services/torrent/qbit-manage.nix
> @@ -0,0 +1,447 @@
> [...]
> +
> +      services."qbit-manage" = {
> +        description = "Tool to manage tasks for qBittorrent";
> +        enable = true;
> +        after = [ "network.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +        preStart = mkIf (cfg.config != null) ''
> +          install -D -m 600 -o '${cfg.user}' -g '${cfg.group}' '${createYAMLConfig cfg.config}' '${cfg.dataDir}/config.yml'

Unfortunately yes, this is where qbit-manage puts all the files that it writes
