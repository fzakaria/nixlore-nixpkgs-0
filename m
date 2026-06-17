From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "texlive: add historic TeX mirrors to mirrors.nix"
Date: Wed, 17 Jun 2026 23:34:36 +0000
Message-ID: <532817.c4736441809@nixpkgs.nixlore.dev>
In-Reply-To: <532817@nixpkgs.nixlore.dev>
References: <532817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532817#issuecomment-4736441809
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First saw this:

https://github.com/user-attachments/assets/ec187f9c-06d8-4cfa-9ca5-8b81ad5352b9

Then 10 minutes later:

https://github.com/user-attachments/assets/84385688-f4dd-4cbf-adfa-929efee66ab7

There is still a diff to even `hello` after this change.
```diff
$ nix-diff /nix/store/rd86bi6mw84brmj6yxdf4ihd1x7qhri6-hello-2.12.3.drv /nix/store/rkpd5n618zqd8q5f4d0qxgjr64i4z586-hello-2.12.3.drv
- /nix/store/rd86bi6mw84brmj6yxdf4ihd1x7qhri6-hello-2.12.3.drv:{out}
+ /nix/store/rkpd5n618zqd8q5f4d0qxgjr64i4z586-hello-2.12.3.drv:{out}
• The input derivation named `hello-2.12.3.tar.gz` differs
  - /nix/store/3f82c9awgpprx69q71vr0bl3jg438dm4-hello-2.12.3.tar.gz.drv:{out}
  + /nix/store/caxwj3bacdwl40n4b6x3mjlb08xb9w0c-hello-2.12.3.tar.gz.drv:{out}
  • The input derivation named `mirrors-list` differs
    - /nix/store/8r0pnpx2gmd6zpmi7qbz6nxhq59ag7rd-mirrors-list.drv:{out}
    + /nix/store/dlfsbw6j62n4gf47sjhh1h2lcfa61dsv-mirrors-list.drv:{out}
    • The environments do not match:
        + texhistoric=https://ftp.math.utah.edu/pub/tex/historic/ https://texlive.info/historic/ https://ftp.tu-chemnitz.de/pub/tug/historic/ https://pi.kwarc.info/historic/ https://mirrors.tuna.tsinghua.edu.cn/tex-historic-archive/ https://mirror.nju.edu.cn/tex-historic/ ftp://tug.org/texlive/historic/
  • Skipping environment comparison
• Skipping environment comparison
```
