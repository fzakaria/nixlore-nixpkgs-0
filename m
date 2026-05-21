From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/immich: fix matplotlib warning in machine-learning; python314Packages.rapidocr: fix compatibility with Immich
Date: Thu, 21 May 2026 18:29:31 +0000
Message-ID: <522428.rc3283479537@nixpkgs.nixlore.dev>
In-Reply-To: <522428.rc3278236922@nixpkgs.nixlore.dev>
References: <522428@nixpkgs.nixlore.dev> <522428.rc3278236922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522428#discussion_r3283479537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -380,6 +380,7 @@ in
>        MACHINE_LEARNING_WORKERS = "1";
>        MACHINE_LEARNING_WORKER_TIMEOUT = "120";
>        MACHINE_LEARNING_CACHE_FOLDER = "/var/cache/immich";
> +      MPLCONFIGDIR = "/var/cache/immich";

We at least mute the warning https://github.com/immich-app/immich/issues/3821#issuecomment-1686790856 , we could also set HOME to the cache directory instead.
