From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkward: init at 0.8.3
Date: Sun, 26 Jul 2026 02:54:32 +0000
Message-ID: <544035.rc3651607297@nixpkgs.nixlore.dev>
In-Reply-To: <544035.patch.89865e0e3111@nixpkgs.nixlore.dev>
References: <544035@nixpkgs.nixlore.dev> <544035.patch.89865e0e3111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544035#discussion_r3651607297
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rk/rkward/package.nix b/pkgs/by-name/rk/rkward/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    license = with lib.licenses; [
> +      gpl2Plus
> +      lgpl21Plus
> +      mit
> +      bsd3
> +      cc0
> +      fdl12Only
> +    ];

```suggestion
      license =
        with lib.licenses;
        OR [
          gpl2Plus
          [
            gpl2Plus
            lgpl21Plus
            mit
            bsd3
            cc0
            fdl12Plus
          ]
        ];
```
Per the [source](https://invent.kde.org/education/rkward/-/blob/a87ffa743577ffc4bead53bdd8b1125112348040/README?blame=1#L13),
>The software as a whole is distributable under the terms of the GNU General Public Licence version 2.0 or later

The first element describes licensing the whole package as GPL2, and the second one is licensing it with the various licenses used in the source, at the end user's discretion.  The formatting is wacky because that's what `treefmt` wants.

I also think that `fdl12Only` should be `f2l12Plus` because the [file](https://invent.kde.org/education/rkward/-/blob/a87ffa743577ffc4bead53bdd8b1125112348040/LICENSES/GFDL-1.2-no-invariants-or-later.txt) in `LICENSES/` is called `GFDL-1.2-no-invariants-or-later.txt`, which, confusingly, means "GFDL v1.2 or later - no invariants" ([source](https://spdx.org/licenses/GFDL-1.2-no-invariants-or-later.html)).
