From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] traccar: 6.15.2 -> 6.15.3
Date: Fri, 08 May 2026 18:40:10 +0000
Message-ID: <516776.rc3210653805@nixpkgs.nixlore.dev>
In-Reply-To: <516776.patch.8f29bba8f783@nixpkgs.nixlore.dev>
References: <516776@nixpkgs.nixlore.dev> <516776.patch.8f29bba8f783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516776#discussion_r3210653805
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/traccar.nix b/nixos/modules/services/monitoring/traccar.nix
> @@ -93,6 +109,8 @@ in
>          wantedBy = [ "multi-user.target" ];
>          wants = [ "network-online.target" ];
>  
> +        environment = lib.mkIf (cfg.environment != { }) cfg.environment;

```suggestion
        inherit (cfg) environment;
```
