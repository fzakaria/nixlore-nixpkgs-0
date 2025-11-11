From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: use finalAttrs.src for all immich derivations
Date: Tue, 11 Nov 2025 15:21:56 +0000
Message-ID: <460603.rc2514640559@nixpkgs.nixlore.dev>
In-Reply-To: <460603.rc2514574430@nixpkgs.nixlore.dev>
References: <460603@nixpkgs.nixlore.dev> <460603.rc2514574430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460603#discussion_r2514640559
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -446,7 +446,7 @@ in
>        wantedBy = [ "multi-user.target" ];
>        inherit (cfg.machine-learning) environment;
>        serviceConfig = commonServiceConfig // {
> -        ExecStart = lib.getExe (cfg.package.machine-learning.override { immich = cfg.package; });
> +        ExecStart = lib.getExe (cfg.package.machine-learning);

Oh yeah, I missed that. Weird that nixfmt didn't catch it though.
