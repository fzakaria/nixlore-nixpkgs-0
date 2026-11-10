From: "pgattic" <pgattic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] horizon: init at 0.2.87 & 2026-12-07
Date: Tue, 10 Nov 2026 00:59:42 +0000
Message-ID: <580999.rc4519854230@nixpkgs.nixlore.dev>
In-Reply-To: <580999@nixpkgs.nixlore.dev>
References: <580999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580999#discussion_r4519854230
X-GitHub-Login: pgattic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261110005942.wVmA57YXumesvk25E7j91ydd7A3JmX9vrESpuMP3h-g@z>

> diff --git a/pkgs/by-name/ho/horizon-launcher/package.nix b/pkgs/by-name/ho/horizon-launcher/package.nix
> @@ -0,0 +1,177 @@
> [...]
> +      hash = "sha256-DylT07dFbPdk4KggtJAdK5Z2wDQWOY7dsSM0OkLheTY=";
> +    };
> +
> +    cargoRoot = "launcher";
> +    buildAndTestSubdir = "launcher";
> +
> +    cargoHash = "sha256-vDcISea/GEKmFQk8VyBbP079dYfJ4ElmwwW2mSsL8A0=";
> +

Here's the desktop icon patch I mentioned.

```suggestion

    # Nix installs the desktop entries and icons. Do not create per-user copies
    # at startup; keep explicit desktop-entry commands available.
    postPatch = ''
      substituteInPlace launcher/src/main.rs \
        --replace-fail 'let _ = horizon_launcher::desktop::repair(backend::exe_path());' \
          '// Desktop integration is provided by the Nix package.'
    '';

```
