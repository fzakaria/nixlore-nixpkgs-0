From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: replace `mkdir` in systemd units with `*Directory` equivalents
Date: Wed, 29 Oct 2025 12:36:31 +0000
Message-ID: <450232.rc2472851329@nixpkgs.nixlore.dev>
In-Reply-To: <450232@nixpkgs.nixlore.dev>
References: <450232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450232#discussion_r2472851329
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/glusterfs.nix b/nixos/modules/services/network-filesystems/glusterfs.nix
> @@ -173,29 +172,30 @@ in
> [...]
>          ExecStart = "${glusterfs}/sbin/glusterd --no-daemon --log-level=${cfg.logLevel} ${toString cfg.extraFlags}";
>          KillMode = cfg.killMode;
>          TimeoutStopSec = cfg.stopKillTimeout;
> +        LogDirectory = [ "glusterfs" ];
> +        LogDirectoryMode = "0755";
> +        StateDirectory = [
> +          "glusterd"
> +          "glusterd/glusterd/hooks"

```suggestion
          "glusterd/hooks"
```
