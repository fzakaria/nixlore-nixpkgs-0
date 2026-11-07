From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zwave-js-ui: fix OTA updates
Date: Sat, 07 Nov 2026 16:52:12 +0000
Message-ID: <565292.rc4502845225@nixpkgs.nixlore.dev>
In-Reply-To: <565292.rc4489873899@nixpkgs.nixlore.dev>
References: <565292@nixpkgs.nixlore.dev> <565292.rc4489873899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565292#discussion_r4502845225
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/zwave-js-ui.nix b/nixos/modules/services/home-automation/zwave-js-ui.nix
> @@ -82,6 +88,10 @@ in
>          RootDirectory = "%t/zwave-js-ui";
>          BindReadOnlyPaths = [
>            "/nix/store"
> +          "/etc/hosts"
> +          "/etc/nsswitch.conf"
> +          "/etc/resolv.conf"
> +          "/run/systemd/resolve"

Great feedback, thank you!  I also added after/wants on `systemd-resolved.service` when that's enabled.  I assume the `/run/systemd/resolve/` files only exist after systemd-resolved is running.
