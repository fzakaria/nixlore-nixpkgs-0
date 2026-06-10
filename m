From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/systemd-xdg-autostart: init
Date: Wed, 10 Jun 2026 17:44:53 +0000
Message-ID: <522341.rc3390342899@nixpkgs.nixlore.dev>
In-Reply-To: <522341.rc3388811025@nixpkgs.nixlore.dev>
References: <522341@nixpkgs.nixlore.dev> <522341.rc3388811025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522341#discussion_r3390342899
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-xdg-autostart.nix b/nixos/tests/systemd-xdg-autostart.nix
> @@ -0,0 +1,72 @@
> [...]
> +      };
> +
> +      desktopItem = pkgs.makeDesktopItem {
> +        name = "systemd-xdg-autostart-test-desktop-item";
> +        desktopName = "Test systemd XDG autostart";
> +        # This tests that the generated systemd service can execute an executable
> +        # that is not specified using an absolute path, but is in the PATH.
> +        exec = executable.meta.mainProgram;

It seems the two are not the same.

```
lib.getExe executable
-> "/nix/store/6can0jjf7dq4fbkprj15zxxcz9fjai99-systemd-xdg-autostart-test-run/bin/systemd-xdg-autostart-test-run"

executable.meta.mainProgram
-> "systemd-xdg-autostart-test-run"
```

Since we're trying to test executing an executable that is on PATH and is not specified using an absolute path, `executable.meta.mainProgram` is preferred here.
