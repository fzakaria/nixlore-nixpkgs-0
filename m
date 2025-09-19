From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Fri, 19 Sep 2025 06:01:10 +0000
Message-ID: <433154.rc2361869885@nixpkgs.nixlore.dev>
In-Reply-To: <433154.rc2356689111@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev> <433154.rc2356689111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#discussion_r2361869885
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/etc-activation.nix b/nixos/modules/system/etc/etc-activation.nix
> @@ -144,36 +144,19 @@
> [...]
> -              ];
> -              after = [
> -                config.boot.initrd.systemd.services.initrd-find-nixos-closure.name
> -              ];
>                before = [ "shutdown.target" ];
>                conflicts = [ "shutdown.target" ];
>                requiredBy = [ "initrd.target" ];
> +              path = [ config.system.nixos-init.package ];

~~Why does it need `chroot-realpath` at all? Isn't the executable just calling itself since it's a multicall, and the function it's resolving to is in the same file as what's making the call?~~

~~Is there a reason that's not just a normal function call?~~

Never mind, it needs to perform an actual chroot, which is safer in a separate process. Could still probably just use `env::args().nth(0)` to get the path though, and then replace the filename with `chroot-realpath`.
