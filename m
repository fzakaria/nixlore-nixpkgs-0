From: "zSuperx" <zSuperx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create bore nixos module
Date: Sun, 21 Dec 2025 04:57:09 +0000
Message-ID: <472353.rc2637546397@nixpkgs.nixlore.dev>
In-Reply-To: <472353.rc2637448585@nixpkgs.nixlore.dev>
References: <472353@nixpkgs.nixlore.dev> <472353.rc2637448585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353#discussion_r2637546397
X-GitHub-Login: zSuperx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bore/bore.nix b/nixos/modules/services/networking/bore/bore.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +        (lib.mkIf (!cfg.skipServerPortCheck) {
> +          assertion = lib.allUnique (extractRemoteAddrs (getEnabled cfg.servers));
> +          message = ''
> +            nix-bore: Detected duplicate values for bore remote `bind-addr`s in `services.bore.servers`. Ensure `bind-addr` is unique across servers!
> +            (To turn off this assertion, set `services.bore.skipServerPortCheck = true;`)
> +          '';
> +        })

I have reworked the assertion logic to show this message:
```
Failed assertions:
- The ‘fileSystems’ option does not specify your root file system.
- You must set the option ‘boot.loader.grub.devices’ or 'boot.loader.grub.mirroredBoots' to make the system bootable.
- Detected duplicate values of the following `local-host:local-port` tuples:
  > localhost:6969 localhost:6970
  Ensure these tuples are unique across attributes in `services.bore.local`!
  (To turn off this assertion, set `services.bore.doLocalPortCheck = false;`)

- Detected duplicate values for `to:remote-port` tuples:
  > bore.pub:6969
  Ensure these tuples are unique across attributes in `services.bore.local`!
  (To turn off this assertion, set `services.bore.doLocalPortCheck = false;`)

- Detected duplicate values for bore remote `bind-addr`s:
  > 0.0.0.0
  Ensure `bind-addr` is unique across attributes in `services.bore.server`!
  (To turn off this assertion, set `services.bore.doServerPortCheck = false;`)
```
Let me know if the formatting/indentation is acceptable. I tried to make it as friendly as possible to the user, but I cannot figure out a way to print the offending definition without blowing up the complexity of the assertion code.
