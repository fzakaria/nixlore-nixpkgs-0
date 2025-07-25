From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Fri, 25 Jul 2025 02:19:14 +0000
Message-ID: <427615.rc2229984662@nixpkgs.nixlore.dev>
In-Reply-To: <427615.patch.5bcba685c2f5@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev> <427615.patch.5bcba685c2f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#discussion_r2229984662
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dict/gcide/default.nix b/pkgs/servers/dict/gcide/default.nix
> @@ -0,0 +1,126 @@
> +{
> +  version ? "0.53",
> +  pkgs ? import <nixpkgs> { },
> +  ...
> +}:

This is not acceptable. Check adjacent files in `pkgs/servers/dict/` to see how dependencies are brought in.

Moreover, do not make this "version generic" -- it makes no sense in Nixpkgs. Check how `finalAttrs.version` is used elsewhere in Nixpkgs to see how to avoid repeating yourself.
