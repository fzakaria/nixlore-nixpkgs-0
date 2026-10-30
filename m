From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: read dbus files only from the system profile
Date: Fri, 30 Oct 2026 09:44:20 +0000
Message-ID: <573943.rc4422330086@nixpkgs.nixlore.dev>
In-Reply-To: <573943.rc4274464997@nixpkgs.nixlore.dev>
References: <573943@nixpkgs.nixlore.dev> <573943.rc4274464997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573943#discussion_r4422330086
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -91,6 +98,11 @@ in
>            {file}`«pkg»/etc/dbus-1/session.d`
>            {file}`«pkg»/share/dbus-1/session.d`
>            {file}`«pkg»/share/dbus-1/services`
> +
> +          The system bus only reads system services and policy from these
> +          packages. Session services are found through
> +          {env}`XDG_DATA_DIRS`, so they also work when installed through
> +          {option}`environment.systemPackages` or a user profile.

I reworded it to be more clear.
We don't prefer `systemPackages`, but if you already add the package to `systemPackages`, you don't need to add it to `dbus.packages` just to have its session services registered.
