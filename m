From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdm: use systemd-userdbd
Date: Wed, 13 May 2026 17:02:56 +0000
Message-ID: <519148.rc3236100918@nixpkgs.nixlore.dev>
In-Reply-To: <519148.patch.d0e9d50fb3e7@nixpkgs.nixlore.dev>
References: <519148@nixpkgs.nixlore.dev> <519148.patch.d0e9d50fb3e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519148#discussion_r3236100918
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
> @@ -286,6 +235,8 @@ in
>      systemd.services.display-manager.wants = [
>        # Because sd_login_monitor_new requires /run/systemd/machines
>        "systemd-machined.service"
> +      # to allocate dynamic gdm-greeter{-N} users
> +      "systemd-userdbd.service"
>        # setSessionScript wants AccountsService
>        "accounts-daemon.service"

I am wondering if our `setSessionScript` thing even still works, given that upstream is moving from AccountsService to userdb and this apparently needs AccountsService.

It’s a bit gross in general. Couldn’t we set an autologin session with a dconf setting or drop‐in file or something? (I know this is a bit orthogonal to this PR in general, but it ties in with using the upstream `gdm.service` and the move away from AccountsService.)
