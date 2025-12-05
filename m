From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark failing packages as broken
Date: Fri, 05 Dec 2025 16:03:18 +0000
Message-ID: <451447.rc2593186127@nixpkgs.nixlore.dev>
In-Reply-To: <451447.patch.1d6417784e14@nixpkgs.nixlore.dev>
References: <451447@nixpkgs.nixlore.dev> <451447.patch.1d6417784e14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451447#discussion_r2593186127
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/cygwin/w32api/default.nix b/pkgs/os-specific/cygwin/w32api/default.nix
> @@ -32,6 +32,8 @@
>      };
>  
>      meta = {
> +      # Marked broken 2025-11-28 because it has failed on Hydra for at least one year.

This broke eval of everything on cygwin.  master already had a fix for this by limiting the platform to cygwin.  I'd like to remove the broken flag in #468157.
