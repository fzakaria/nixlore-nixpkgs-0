From: "haug1" <haug1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: 1.16.6 -> 1.20.4
Date: Sun, 14 Jun 2026 10:47:19 +0000
Message-ID: <508497.c4701506999@nixpkgs.nixlore.dev>
In-Reply-To: <508497@nixpkgs.nixlore.dev>
References: <508497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508497#issuecomment-4701506999
X-GitHub-Login: haug1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I just encountered the same missing `PYTHONPATH` issue on `nixos-26.05`. Faugus could not download Proton-GE or launch games until I added the wrapper fix locally.

Would it be possible to backport the fix to `nixos-26.05`? I believe anyone using Faugus 1.16.6 from the stable branch may encounter this issue now.
Here's how I fixed it in my nix config:
```nix
  faugusLauncher = pkgs.faugus-launcher.overrideAttrs (old: {
    preFixup =
      (old.preFixup or "")
      + ''
        makeWrapperArgs+=(
          --prefix PYTHONPATH : "$out/${pkgs.python3.sitePackages}"
        )
      '';
  });
```
