From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envfs: fix compatibility with systemd in initrd
Date: Fri, 06 Mar 2026 04:37:09 +0000
Message-ID: <494001.rc2893774322@nixpkgs.nixlore.dev>
In-Reply-To: <494001.patch.3a6f7a60acf4@nixpkgs.nixlore.dev>
References: <494001@nixpkgs.nixlore.dev> <494001.patch.3a6f7a60acf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494001#discussion_r2893774322
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/envfs.nix b/nixos/modules/tasks/filesystems/envfs.nix
> @@ -74,5 +85,23 @@ in
>      # We no longer need those when using envfs
>      system.activationScripts.usrbinenv = lib.mkForce "";
>      system.activationScripts.binsh = lib.mkForce "";
> +
> +    # When systemd is used in the initrd, it checks that /usr/ is populated
> +    # on the target root filesystem before performing switch-root. Since envfs
> +    # disables the activation scripts that would normally create /usr/bin/env,

It would be more accurate to say that it's disabled above, rather than by envfs
