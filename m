From: "Hyffer" <Hyffer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus: patch lxc/rootfs directory to fix tmpfs-overlay
Date: Thu, 08 Jan 2026 00:41:15 +0000
Message-ID: <477631.rc2670500497@nixpkgs.nixlore.dev>
In-Reply-To: <477631.patch.1af136f785fb@nixpkgs.nixlore.dev>
References: <477631@nixpkgs.nixlore.dev> <477631.patch.1af136f785fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477631#discussion_r2670500497
X-GitHub-Login: Hyffer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/incus/generic.nix b/pkgs/by-name/in/incus/generic.nix
> @@ -108,6 +108,17 @@ buildGoModule (finalAttrs: {
>    # required for go-cowsql.
>    CGO_LDFLAGS_ALLOW = "(-Wl,-wrap,pthread_create)|(-Wl,-z,now)";
>  
> +  # add our lxc location to incus's acceptable rootFsPaths
> +  # this is necessary for tmpfs/tmpfs-overlay to work

Just notice this. The comment is a bit misleading. "tmpfs" is not related, only "tmpfs-overlay".
