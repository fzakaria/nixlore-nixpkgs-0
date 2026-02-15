From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: Fix wrong freetype getting linked in cross
Date: Sun, 15 Feb 2026 05:25:14 +0000
Message-ID: <490128.c3903346636@nixpkgs.nixlore.dev>
In-Reply-To: <490128@nixpkgs.nixlore.dev>
References: <490128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490128#issuecomment-3903346636
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doing `nix-build -A pkgsCross.aarch64-multiplatform.grub2`:
it succeeds, but logs some different info during configure:
```diff
- checking for freetype2... yes
- checking for ft2build.h... yes
+ checking for freetype2... no
+ ./configure: line 43040: $(PKG_CONFIG_FOR_BUILD): command not found
 ...
- Build-time grub-mkfont: Yes
- With unifont from /nix/store/6d4rjzwgsh8vlr8pmzikxzlm5jrnd4lc-unifont-aarch64-unknown-linux-gnu-16.0.03/share/fonts/unifont.pcf.gz
+ Build-time grub-mkfont: No (need freetype2 library)
+ Without unifont (no build-time grub-mkfont)
```

`$out/share/grub` also lacks a few files previously present:
- ascii.h
- ascii.pf2
- euro.pf2
- unicode.pf2
- widthspec.h

i don't know the significance of those, probably they're restored by fixing the freetype2 / grub-mkfont / unifont config though.
