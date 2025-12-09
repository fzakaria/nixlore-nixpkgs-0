From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: move packages and modules to secshell maintainer
Date: Tue, 09 Dec 2025 11:04:41 +0000
Message-ID: <454244.rc2602163204@nixpkgs.nixlore.dev>
In-Reply-To: <454244.patch.9a235f28d7e5@nixpkgs.nixlore.dev>
References: <454244@nixpkgs.nixlore.dev> <454244.patch.9a235f28d7e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454244#discussion_r2602163204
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

Please set `meta.teams` instead, it has a slightly different format than `maintainers`, and internally it sets `meta.maintainers` correctly.
```suggestion
  meta.teams = with lib.teams; [ secshell ];
```
