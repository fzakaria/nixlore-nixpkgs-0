From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: move scripts to separate output
Date: Wed, 03 Sep 2025 19:25:11 +0000
Message-ID: <431959.c3250494026@nixpkgs.nixlore.dev>
In-Reply-To: <431959@nixpkgs.nixlore.dev>
References: <431959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431959#issuecomment-3250494026
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, here:
```
/nix/store/5mfndzkv95w41y8jpk0zw3jwnb81w5h6-e2fsprogs-1.47.3-bin
└───bin/badblocks: ….h.................../nix/store/cwdz2vy0kkc17aw2s1b3sw7wspy8rs7j-gettext-0.25.1/lib/libintl.8.dy…
    → /nix/store/cwdz2vy0kkc17aw2s1b3sw7wspy8rs7j-gettext-0.25.1
    └───bin/autopoint: …#!/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/sh.#.# Copyright…
        → /nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3
```

Obtained by removing the check and then running `nix why-depends --precise` on the pair of paths.
