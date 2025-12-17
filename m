From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: 25.11 database migration race condition
Date: Wed, 17 Dec 2025 16:19:39 +0000
Message-ID: <465573.c3666117197@nixpkgs.nixlore.dev>
In-Reply-To: <465573@nixpkgs.nixlore.dev>
References: <465573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465573#issuecomment-3666117197
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My change might have an issue when:
>
> 1. you’re NOT migrating the db, so startup is very fast and
>
> 2. you’ve configured the gui to be disabled

I started working on a pull request that will fix this issue. While I was working on my pull request, I had a similar concern about that second scenario. The code that I have been writing depends on the Syncthing REST API as well, and [disabling the GUI also disables the REST API](https://docs.syncthing.net/users/config.html#gui-element).

After doing some research, I’ve come to the conclusion that this is actually not an issue that we need to worry about. The version of `syncthing-init.service` that’s in Nixpkgs’s `master` branch already depends on Syncthing’s REST API. This means that if you have a NixOS configuration that disables Syncthing’s GUI/REST API and uses `syncthing-init.service`, then you have a broken NixOS configuration. I was able to verify this by doing the following:

1. Create a file named `test-syncthing-init-without-gui.nix` that contains the following Nix expression:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      nixpkgsCommit = "68f48a6295d7c9e1086b6122f255194874bd0c83";
      nixpkgsDirectory = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
        sha256 = "0rsx4yr1nnvizq4dgwc4ckcils26ka6skkzpyq40jkhfwnjk8g1m";
      };
      pkgs = import nixpkgsDirectory { };
    in
    pkgs.testers.runNixOSTest {
      name = "test-syncthing-init-without-gui";
      nodes.main = {
        services.syncthing = {
          enable = true;
          settings.gui.enabled = false;
        };
      };
      testScript = ''
        main.start(allow_reboot=True)
        main.wait_for_unit("default.target")
        main.reboot()
        main.wait_for_unit("syncthing-init.service", None, 3600)
      '';
    }
    ```
1. Try to build that Nix expression by running this command:

    ```bash
    nix-build <path to test-syncthing-init-without-gui.nix>
    ```
[Here’s what happens what I try building that Nix expression.](https://gist.github.com/Jayman2000/5913a24d8bda3386cabc6f8e8a7c9a62) On the second boot, `syncthing-init.service` spends about 50 minutes trying to access the Syncthing REST API. After that, its [state](https://www.freedesktop.org/software/systemd/man/latest/systemd.html#Units) changes to `failed`.

With that in mind, it looks like we don’t have worry about users users who have the GUI disabled. All of those users don’t use `syncthing-init.service` or use a broken `syncthing-init.service`. Either way, adding a few additional uses of Syncthing’s REST API (or its temporary REST API) to `syncthing-init.service` isn’t going to make their setups more or less broken.
