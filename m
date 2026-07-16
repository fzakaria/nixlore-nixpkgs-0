From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314Packages.flash-attn: remove psutil from setup_requires as we do not require it because we set MAX_JOBS
Date: Thu, 16 Jul 2026 14:39:25 +0000
Message-ID: <542603.rc3596400590@nixpkgs.nixlore.dev>
In-Reply-To: <542603.patch.769c438adb12@nixpkgs.nixlore.dev>
References: <542603@nixpkgs.nixlore.dev> <542603.patch.769c438adb12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542603#discussion_r3596400590
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flash-attn/default.nix b/pkgs/development/python-modules/flash-attn/default.nix
> @@ -27,125 +27,129 @@
> [...]
> +    hash = "sha256-IgK517JorAf9ERcimusF20HgnuETBNKgnGaOxWBuV/M=";
> +  };
> +
> +  postPatch = ''
> +    # Avoid that MAX_JOBS could be ignored with future updates
> +    substituteInPlace setup.py \
> +      --replace-fail '"psutil",' ""
> +  '';

```suggestion
  # Avoid that MAX_JOBS could be ignored with future updates
  postPatch = ''
    substituteInPlace setup.py \
      --replace-fail '"psutil",' ""
  '';
```
