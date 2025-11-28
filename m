From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: add setting openFirewall
Date: Fri, 28 Nov 2025 15:26:01 +0000
Message-ID: <464984.rc2571983995@nixpkgs.nixlore.dev>
In-Reply-To: <464984.patch.48f5eed15a43@nixpkgs.nixlore.dev>
References: <464984@nixpkgs.nixlore.dev> <464984.patch.48f5eed15a43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464984#discussion_r2571983995
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -269,6 +277,8 @@ in
>      environment.etc."netdata/netdata.conf".source = configFile;
>      environment.etc."netdata/conf.d".source = configDirectory;
>  
> +    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ 19999 ];

```suggestion
    networking.firewall.allowedTCPPorts = lib.optional cfg.openFirewall 19999;
```

`mkIf` is for attrsets, otherwise LGTM
