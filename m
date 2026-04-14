From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cupsd: hide desktop entry if webInterface is disabled
Date: Tue, 14 Apr 2026 15:21:24 +0000
Message-ID: <509993.rc3080561090@nixpkgs.nixlore.dev>
In-Reply-To: <509993.patch.bd3c472891b4@nixpkgs.nixlore.dev>
References: <509993@nixpkgs.nixlore.dev> <509993.patch.bd3c472891b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509993#discussion_r3080561090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
> @@ -373,13 +388,13 @@ in
> [...]
> +    environment.systemPackages =
> +      optional (!cfg.webInterface) hiddenDesktopEntry
> +      # We need xdg-open (part of xdg-utils) for the desktop-file to proper open the users default-browser when opening "Manage Printing"
> +      # https://github.com/NixOS/nixpkgs/pull/237994#issuecomment-1597510969
> +      ++ optional cfg.webInterface xdg-utils
> +      ++ [ cups.out ]
> +      ++ optional polkitEnabled cups-pk-helper;
>      environment.etc.cups.source = "/var/lib/cups";

```suggestion
      [ cups.out ] ++ (if cfg.webInterface then [
      # We need xdg-open (part of xdg-utils) for the desktop-file to proper open the users default-browser when opening "Manage Printing"
        xdg-utils
      ] else [
        hiddenDesktopEntry
      ])
      ++ optional polkitEnabled cups-pk-helper;
    environment.etc.cups.source = "/var/lib/cups";
```
