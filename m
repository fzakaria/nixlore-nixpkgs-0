From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phosh: set i18n.inputMethod to ibus for functional OSK
Date: Tue, 11 Aug 2026 17:50:28 +0000
Message-ID: <551433.c5256827602@nixpkgs.nixlore.dev>
In-Reply-To: <551433@nixpkgs.nixlore.dev>
References: <551433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551433#issuecomment-5256827602
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

phosh already does this part:
```
    services.gnome.core-shell.enable = true;
    services.gnome.core-os-services.enable = true;
```

and nixos/modules/desktop-managers/gnome.nix consumes that to output:

```nix
      i18n.inputMethod.enable = mkDefault true;
      i18n.inputMethod.type = mkDefault "ibus";
```

so this _should_ have already been working. i think the actual change here is `ibus.waylandFrontend = true`; i wonder if we can also push that part into gnome.nix.
