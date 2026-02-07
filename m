From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprvoice: init at version 0.1.13
Date: Sat, 07 Feb 2026 13:25:34 +0000
Message-ID: <480836.rc2777543361@nixpkgs.nixlore.dev>
In-Reply-To: <480836.patch.1e0453678f53@nixpkgs.nixlore.dev>
References: <480836@nixpkgs.nixlore.dev> <480836.patch.1e0453678f53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480836#discussion_r2777543361
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprvoice/package.nix b/pkgs/by-name/hy/hyprvoice/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    repo = "hyprvoice";
> +    rev = "v${version}";
> +    hash = "sha256-mQZ06Go0p9ZeXci6bJCwCiJCkQkcmIcBp2UDb4y33to=";
> +  };
> +
> +  vendorHash = "sha256-qYZGccprn+pRbpVeO1qzSOb8yz/j/jdzPMxFyIB9BNA=";
> +
> +  doCheck = false;

Unit tests seem to be passing for me.

```suggestion
  nativeCheckInputs = [
    wl-clipboard
    wtype
    ydotool
  ];

  checkFlags = [
    # Tests require a running wayland compositor and pipewire
    "-skip=TestInjector|TestRecorder"
  ];
```
