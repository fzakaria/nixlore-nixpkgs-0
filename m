From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing-relay: add cert and key option
Date: Tue, 06 Oct 2026 19:18:46 +0000
Message-ID: <513794.rc4199504469@nixpkgs.nixlore.dev>
In-Reply-To: <513794.patch.95e82728f50a@nixpkgs.nixlore.dev>
References: <513794@nixpkgs.nixlore.dev> <513794.patch.95e82728f50a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513794#discussion_r4199504469
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing-relay.nix b/nixos/modules/services/networking/syncthing-relay.nix
> @@ -142,9 +158,23 @@ in
> [...]
> -        LoadCredential = optional (cfg.token != null) "token:${cfg.token}";
> +        LoadCredential =
> +          optional (cfg.token != null) "token:${cfg.token}"
> +          ++ optional (cfg.key != null) "key:${cfg.key}"
> +          ++ optional (cfg.cert != null) "cert:${cfg.cert}";
>  
>          Restart = "on-failure";
> +        ExecStartPre =

You can use `preStart` here instead and then you don't need to call the bash writer separately (and you optionally get shellcheck too if you enable `enableStrictShellChecks`).
