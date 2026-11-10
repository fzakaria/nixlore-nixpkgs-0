From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-app-center: init at 0.3.0
Date: Tue, 10 Nov 2026 21:11:18 +0000
Message-ID: <572603.rc4530591218@nixpkgs.nixlore.dev>
In-Reply-To: <572603.patch.7ce7fedc18ce@nixpkgs.nixlore.dev>
References: <572603@nixpkgs.nixlore.dev> <572603.patch.7ce7fedc18ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572603#discussion_r4530591218
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nix-app-center.nix b/nixos/tests/nix-app-center.nix
> @@ -0,0 +1,15 @@
> [...]
> +
> +  nodes.machine.programs.nix-app-center.enable = true;
> +
> +  testScript = ''
> +    machine.wait_for_unit("multi-user.target")
> +    machine.succeed("nix-app-center-cli --version | grep -q 'nix-app-center'")
> +    machine.succeed("test -e /run/current-system/sw/share/applications/io.github.sptapyo.NixAppCenter.desktop")
> +    machine.succeed("test -e /run/current-system/sw/share/gnome-shell/search-providers/io.github.sptapyo.NixAppCenter.search-provider.ini")

That is a useless test and the version check is already in the package. We want to check functionality here or we can drop this again
