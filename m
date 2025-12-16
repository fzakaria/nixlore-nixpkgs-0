From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: Add termios2 patches for glibc 2.42 compat
Date: Tue, 16 Dec 2025 12:09:20 +0000
Message-ID: <471270.rc2623016567@nixpkgs.nixlore.dev>
In-Reply-To: <471270.patch.baedcd56d4bc@nixpkgs.nixlore.dev>
References: <471270@nixpkgs.nixlore.dev> <471270.patch.baedcd56d4bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471270#discussion_r2623016567
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -268,6 +268,10 @@ stdenv.mkDerivation (finalAttrs: {
>        sha256 = "sha256-oC+bRjEHixv1QEFO9XAm4HHOwoiT+NkhknKGPydnZ5E=";
>        revert = true;
>      })
> +
> +    # Implement termios2 (TCGETS2 etc) for glibc 2.42 compatibility
> +    # https://gitlab.com/qemu-project/qemu/-/issues/3065
> +    ./termios2.patch

Alternatively, following the letter of the rule "patches that are remotely available are fetched rather than vendored":

```suggestion
    (fetchpatch {
      url = "https://raw.githubusercontent.com/AOSC-Dev/aosc-os-abbs/164055ad888cc6ad4773d186a44c3dc732aa36de/app-virtualization/qemu/01-shared/patches/0004-FROMLIST-Add-termios2-support-to-linux-user.patch";
      hash = "sha256-Fxky0kRVy6hQv+qhzhiFL0Kd8gMtmqjJBbNYtZLsUm8=";
    })
    (fetchpatch {
      url = "https://raw.githubusercontent.com/AOSC-Dev/aosc-os-abbs/164055ad888cc6ad4773d186a44c3dc732aa36de/app-virtualization/qemu/01-shared/patches/0005-AOSCOS-linux-user-fixup-termios2-related-things-on-P.patch";
      hash = "sha256-USPfI3yZS2iuTjOaHyun2kY0jq+Zhg2RVQ1GMEg0ePI=";
    })
    (fetchpatch {
      url = "https://raw.githubusercontent.com/AOSC-Dev/aosc-os-abbs/164055ad888cc6ad4773d186a44c3dc732aa36de/app-virtualization/qemu/01-shared/patches/0006-FROMLIST-Add-termios2-support-to-alpha-target.patch";
      hash = "sha256-5e5vUp9nr96ZmVA98W/ETReLbkofayysJXlx1Ck9gDs=";
    })
    (fetchpatch {
      url = "https://raw.githubusercontent.com/AOSC-Dev/aosc-os-abbs/164055ad888cc6ad4773d186a44c3dc732aa36de/app-virtualization/qemu/01-shared/patches/0007-FROMLIST-Add-termios2-support-to-hppa-target.patch";
      hash = "sha256-nls6eTOB06eqACjQ/r1sQvb9YaYmrpJcegsDGqKAOaI=";
    })
    (fetchpatch {
      url = "https://raw.githubusercontent.com/AOSC-Dev/aosc-os-abbs/164055ad888cc6ad4773d186a44c3dc732aa36de/app-virtualization/qemu/01-shared/patches/0008-FROMLIST-Add-termios2-support-to-mips-target.patch";
      hash = "sha256-GrBhyMq2QiCc+WlUwaB9j4G8vB3ipxJRV5Hvyab/5Fk=";
    })
    (fetchpatch {
      url = "https://raw.githubusercontent.com/AOSC-Dev/aosc-os-abbs/164055ad888cc6ad4773d186a44c3dc732aa36de/app-virtualization/qemu/01-shared/patches/0009-FROMLIST-Add-termios2-support-to-sh4-target.patch";
      hash = "sha256-h+9eC6H8/GJ85Lt1Y0ggdJbbgTIvDfIJkPQfX/FgO4c=";
    })
    (fetchpatch {
      url = "https://raw.githubusercontent.com/AOSC-Dev/aosc-os-abbs/164055ad888cc6ad4773d186a44c3dc732aa36de/app-virtualization/qemu/01-shared/patches/0010-FROMLIST-Add-termios2-support-to-sparc-target.patch";
      hash = "sha256-/JvF25aSR2mBSvkpqupDySMJYZI+lv7L0YwhqiaDk3A=";
    })
    (fetchpatch {
      url = "https://raw.githubusercontent.com/AOSC-Dev/aosc-os-abbs/164055ad888cc6ad4773d186a44c3dc732aa36de/app-virtualization/qemu/01-shared/patches/0011-FROMLIST-linux-user-Add-missing-termios-baud-rates.patch";
      hash = "sha256-yb6MMY+3xHIupSSvfvKMBs00bK0klCkfn0W5fLPUTvc=";
    })
```
