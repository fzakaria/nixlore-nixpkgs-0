From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sane-backends: avoid LD_LIBRARY_PATH fuckery
Date: Tue, 03 Nov 2026 20:24:28 +0000
Message-ID: <582714.rc4460031014@nixpkgs.nixlore.dev>
In-Reply-To: <582714.patch.051c3b921aaf@nixpkgs.nixlore.dev>
References: <582714@nixpkgs.nixlore.dev> <582714.patch.051c3b921aaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582714#discussion_r4460031014
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/sane.nix b/nixos/modules/services/hardware/sane.nix
> @@ -69,12 +49,6 @@ in
> [...]
> -      type = lib.types.bool;
> -      default = false;
> -      description = "Use a development snapshot of SANE scanner drivers.";
> -    };
> -
>      hardware.sane.extraBackends = lib.mkOption {
>        type = lib.types.listOf lib.types.path;
>        default = [ ];

the description of this option would be a nice place to document `passthru.saneBackendNames`
