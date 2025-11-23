From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sing-box: wait until network is up
Date: Sun, 23 Nov 2025 14:45:05 +0000
Message-ID: <449541.rc2554126520@nixpkgs.nixlore.dev>
In-Reply-To: <449541.patch.716ce143d9cc@nixpkgs.nixlore.dev>
References: <449541@nixpkgs.nixlore.dev> <449541.patch.716ce143d9cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449541#discussion_r2554126520
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sing-box.nix b/nixos/modules/services/networking/sing-box.nix
> @@ -88,6 +88,8 @@ in
>            "${lib.getExe cfg.package} -D \${STATE_DIRECTORY} -C \${RUNTIME_DIRECTORY} run"
>          ];
>        };
> +      # After= is specified by upstream
> +      wants = [ "network-online.target" ];

There should be an assertion which forces you to also set requires network-online.target
