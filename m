From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system76-scheduler: remove bcc from closure if execsnoop is disabled
Date: Mon, 21 Sep 2026 18:26:59 +0000
Message-ID: <565581.rc4065158552@nixpkgs.nixlore.dev>
In-Reply-To: <565581.patch.9a11516b6a4b@nixpkgs.nixlore.dev>
References: <565581@nixpkgs.nixlore.dev> <565581.patch.9a11516b6a4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565581#discussion_r4065158552
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/system76-scheduler.nix b/nixos/modules/services/desktops/system76-scheduler.nix
> @@ -141,6 +141,7 @@ let
>        )
>      );
>  
> +  package = cfg.package.override { useExecsnoop = cfg.useExecsnoop; };

This causes a rebuild. We shouldn't be overriding packages in modules.
