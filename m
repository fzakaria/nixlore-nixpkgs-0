From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: support bzip2, lz4 and zstd compression formats
Date: Mon, 01 Dec 2025 14:47:57 +0000
Message-ID: <466666.rc2577392117@nixpkgs.nixlore.dev>
In-Reply-To: <466666.patch.88feed68a57c@nixpkgs.nixlore.dev>
References: <466666@nixpkgs.nixlore.dev> <466666.patch.88feed68a57c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466666#discussion_r2577392117
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
> @@ -11,78 +11,78 @@ let
> [...]
> -        umoci
> -      ]
> -      ++ lib.optionals (lib.versionAtLeast cfg.package.version "6.11.0") [
> -        lego
> -      ]
> -      ++ lib.optionals config.security.apparmor.enable [
> -        apparmor-bin-utils
> +  path =

I think I'd prefer this to stay as serverBinPath, or maybe serverPath. These should only need to be added to the server. You can use `path = serverPath` below instead of the inherit.
