From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: read dbus files only from the system profile
Date: Wed, 14 Oct 2026 15:02:47 +0000
Message-ID: <573943.c6171414143@nixpkgs.nixlore.dev>
In-Reply-To: <573943@nixpkgs.nixlore.dev>
References: <573943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573943#issuecomment-6171414143
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So for packages containing session services, there is no dedicated configuration option for registration; they can only be added to `environment.systemPackages`. That said, some people, myself included, dislike this design.
> 
>     * [ dbus broker errors "ignoring duplicate name" #303078 (comment)](https://github.com/NixOS/nixpkgs/issues/303078#issuecomment-5364961872)
> 
>     * [nixos/polkit: add `packages` option #481862](https://github.com/NixOS/nixpkgs/pull/481862)

You can still just add them to `dbus.packages` and they will end up on the dbus search path without having their binaries on `PATH`, see line 152 and below in `dbus.nix`, we create a `buildEnv` with only the dbus config files from `dbus.packages` that gets added to `systemPackages`.
