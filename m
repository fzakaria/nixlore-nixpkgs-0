From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modular-services: add portable `process.environment`
Date: Sat, 25 Jul 2026 00:25:21 +0000
Message-ID: <518860.rc3648887158@nixpkgs.nixlore.dev>
In-Reply-To: <518860.patch.608690995f21@nixpkgs.nixlore.dev>
References: <518860@nixpkgs.nixlore.dev> <518860.patch.608690995f21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518860#discussion_r3648887158
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/systemd/service.nix b/nixos/modules/system/service/systemd/service.nix
> @@ -1,3 +1,9 @@
> +# Non-module arguments
> +# These are separate from the module arguments to avoid implicit dependencies.
> +# This makes service modules self-contained, allowing mixing of Nixpkgs versions.
> +{ pkgs }:

It seems that this breaks home-manager at this location. https://github.com/nix-community/home-manager/blob/master/modules/services-modular/service.nix

Changing the import in the home-manager service.nix file to the following  appears to fix it. I'm not sure if there are many other consumers of this file?

```nix
(import (nixpkgsPath + "/nixos/modules/system/service/systemd/service.nix") { inherit pkgs; })
```
