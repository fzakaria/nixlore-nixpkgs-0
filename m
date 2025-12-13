From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: move packages and modules to secshell maintainer
Date: Sat, 13 Dec 2025 00:51:20 +0000
Message-ID: <454244.rc2615921071@nixpkgs.nixlore.dev>
In-Reply-To: <454244.rc2602163204@nixpkgs.nixlore.dev>
References: <454244@nixpkgs.nixlore.dev> <454244.rc2602163204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454244#discussion_r2615921071
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/suricata/default.nix b/nixos/modules/services/networking/suricata/default.nix
> @@ -22,7 +22,7 @@ let
>      ;
>  in
>  {
> -  meta.maintainers = with lib.maintainers; [ felbinger ];
> +  meta.maintainers = with lib.teams; [ secshell ];

You're right, `meta.teams` only exists for packages.
For modules you should do `meta.maintainers = lib.teams.secshell.members;`
