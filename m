From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vte: restore lightweight shell integration, build without app; nixos/gdm: generate users
Date: Sat, 22 Nov 2025 23:12:57 +0000
Message-ID: <463526.rc2553431259@nixpkgs.nixlore.dev>
In-Reply-To: <463526.patch.ba247b73ce31@nixpkgs.nixlore.dev>
References: <463526@nixpkgs.nixlore.dev> <463526.patch.ba247b73ce31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463526#discussion_r2553431259
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
> @@ -179,47 +179,33 @@ in
> [...]
> +        lib.nameValuePair ("gdm-greeter-" + i) {
> +          isSystemUser = true;
> +          uid = 60578 + i;
> +          group = "gdm";
> +          home = "/run/gdm-" + i;
> +        }
> +      ))
> +    ];

Just verified that there are still here after fixing the int to string conversion.

```
nix-repl> nixosTests.gnome.config.nodes.machine.users.users.gdm
nixosTests.gnome.config.nodes.machine.users.users.gdm            nixosTests.gnome.config.nodes.machine.users.users.gdm-greeter-3
nixosTests.gnome.config.nodes.machine.users.users.gdm-greeter    nixosTests.gnome.config.nodes.machine.users.users.gdm-greeter-4
nixosTests.gnome.config.nodes.machine.users.users.gdm-greeter-1
nixosTests.gnome.config.nodes.machine.users.users.gdm-greeter-2
nix-repl> nixosTests.gnome.config.nodes.machine.users.users.gdm
```
