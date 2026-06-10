From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/systemd-xdg-autostart: init
Date: Wed, 10 Jun 2026 17:40:34 +0000
Message-ID: <522341.rc3390314639@nixpkgs.nixlore.dev>
In-Reply-To: <522341.rc3388830603@nixpkgs.nixlore.dev>
References: <522341@nixpkgs.nixlore.dev> <522341.rc3388830603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522341#discussion_r3390314639
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-xdg-autostart.nix b/nixos/tests/systemd-xdg-autostart.nix
> @@ -0,0 +1,72 @@
> [...]
> +  testScript = ''
> +    start_all()
> +
> +    machine.wait_for_unit("multi-user.target")
> +
> +    machine.systemctl("start run-xdg-autostart.target", user="${user}")
> +    machine.wait_for_file("/tmp/test-ran-successfully", timeout=60)
> +  '';

What do you mean by a negative test case? Making sure that an XDG autostart entry doesn't run when `xdg.autostart.enable = false`?
