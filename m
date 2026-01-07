From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system-path: remove more wrappers
Date: Wed, 07 Jan 2026 11:06:23 +0000
Message-ID: <477696.rc2668004472@nixpkgs.nixlore.dev>
In-Reply-To: <477696.patch.7d2c68dd9a52@nixpkgs.nixlore.dev>
References: <477696@nixpkgs.nixlore.dev> <477696.patch.7d2c68dd9a52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477696#discussion_r2668004472
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -213,7 +213,7 @@ in
>        # outputs TODO: note that the tools will often not be linked by default
>        postBuild = ''
>          # Remove wrapped binaries, they shouldn't be accessible via PATH.
> -        find $out/bin -maxdepth 1 -name ".*-wrapped" -type l -delete
> +        find $out/bin -maxdepth 1 -name ".*-wrapped_*" -type l -delete

This will instead keep those only ending in `-wrapped` but not `wrapped_*`.
