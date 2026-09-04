From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/btrfs: refactor autoScrub services
Date: Fri, 04 Sep 2026 21:06:15 +0000
Message-ID: <559627.rc3937883908@nixpkgs.nixlore.dev>
In-Reply-To: <559627.rc3936210679@nixpkgs.nixlore.dev>
References: <559627@nixpkgs.nixlore.dev> <559627.rc3936210679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559627#discussion_r3937883908
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
> @@ -149,66 +149,117 @@ in
> [...]
> -        listToAttrs (map scrubService cfgScrub.fileSystems);
> +        # prevent problems with MemoryDenyWriteExecute
> +        environment.PYTHON_JIT = "0";
> +
> +        unitConfig.RequiresMountsFor = "%f";
> +
> +        serviceConfig =
> +          let

I disagree with silently skipping the service if the path to scrub is missing.
Also, `RequiresMountsFor` can be used with device files, it just ensures `/dev` is mounted, leaving the mounting of the actual filesystem to the user.
Maybe @cvengler can express her opinion on the matter.

Since I forgot about scrubbing device files I added them to the tests and adjusted the sandbox settings.
