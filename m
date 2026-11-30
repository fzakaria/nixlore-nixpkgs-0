From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbeehive: init at 0.12.1
Date: Mon, 30 Nov 2026 06:55:38 +0000
Message-ID: <595400.rc4735852493@nixpkgs.nixlore.dev>
In-Reply-To: <595400.patch.acd211d21e80@nixpkgs.nixlore.dev>
References: <595400@nixpkgs.nixlore.dev> <595400.patch.acd211d21e80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595400#discussion_r4735852493
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usbeehive/package.nix b/pkgs/by-name/us/usbeehive/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    cargoCheckNoDefaultFeatures = true;
> +    cargoCheckFeatures = [ "dbus" ];
> +
> +    nativeBuildInputs = [ pkg-config ];
> +    buildInputs = [ udev ];
> +
> +    doCheck = true;
> +  };

could probably do something like:

```nix
passthru.tests.dbus = finalAttrs.finalPackage.overrideAttrs {
    cargoBuildNoDefaultFeatures = true;
    cargoBuildFeatures = [ "dbus" ];
    cargoCheckNoDefaultFeatures = true;
    cargoCheckFeatures = [ "dbus" ];
};
```
