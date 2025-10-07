From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sing-box: wait until network is up
Date: Tue, 07 Oct 2025 16:10:34 +0000
Message-ID: <449541.rc2411157516@nixpkgs.nixlore.dev>
In-Reply-To: <449541.patch.716ce143d9cc@nixpkgs.nixlore.dev>
References: <449541@nixpkgs.nixlore.dev> <449541.patch.716ce143d9cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449541#discussion_r2411157516
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sing-box.nix b/nixos/modules/services/networking/sing-box.nix
> @@ -88,6 +88,7 @@ in
>            "${lib.getExe cfg.package} -D \${STATE_DIRECTORY} -C \${RUNTIME_DIRECTORY} run"
>          ];
>        };
> +      wants = [ "network-online.target" ];

```suggestion
      # The upstream vendor's service file already includes After=network-online.target,
      # so we only need to add it to Wants here.
      wants = [ "network-online.target" ];
```
