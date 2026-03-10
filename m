From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] holo-daemon: 0.8.0 -> 0.9.0; init modular service
Date: Tue, 10 Mar 2026 14:05:11 +0000
Message-ID: <498536.rc2911990620@nixpkgs.nixlore.dev>
In-Reply-To: <498536.patch.9b28471da837@nixpkgs.nixlore.dev>
References: <498536@nixpkgs.nixlore.dev> <498536.patch.9b28471da837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498536#discussion_r2911990620
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/holo-daemon-modular.nix b/nixos/tests/holo-daemon-modular.nix
> @@ -0,0 +1,67 @@
> [...]
> +      # holo-cli connects to the daemon at startup
> +      # features a bash-like editing functionality for interactive use
> +      # uses -c option to execute arguments as commands
> +
> +      machine.wait_for_unit("multi-user.target")
> +
> +      # TODO: Add systemd service to modular service
> +      # machine.wait_for_unit("holo-daemon.service")

You've already created one by setting `system.services.holo-daemon`.

If needed you can adjust systemd-specific stuff using `systemd.service.*` where you can define the usual NixOS systemd service options.
