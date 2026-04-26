From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluetooth: add "auto" option to powerOnBoot for persisting power state
Date: Sun, 26 Apr 2026 09:51:43 +0000
Message-ID: <506168.rc3143299704@nixpkgs.nixlore.dev>
In-Reply-To: <506168.patch.dc803177bcb6@nixpkgs.nixlore.dev>
References: <506168@nixpkgs.nixlore.dev> <506168.patch.dc803177bcb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506168#discussion_r3143299704
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bluetooth.nix b/nixos/tests/bluetooth.nix
> @@ -0,0 +1,57 @@
> [...]
> +    };
> +  };
> +
> +  testScript = ''
> +    start_all()
> +
> +    with subtest("powerOnBoot = true sets AutoEnable = true"):
> +        config = powerOn.succeed("cat /etc/bluetooth/main.conf")

It's a bit wasteful to run 3 VMs just to check some statically generated files.
You could use one base system and specialisations, then directly inspecting `${nodes.machine.system.build.toplevel}/specialisation/*/etc/bluetooth/main.conf`.

It would be cool to test if the service actually changes the bluetooth controller state, but I don't it's currently possible. bluez includes a simulator, but it doesn't look like it's being built in Nixpkgs.
