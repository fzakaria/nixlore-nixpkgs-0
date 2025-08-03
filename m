From: "fcodes0" <fcodes0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Linux Kernel 6.16
Date: Sun, 03 Aug 2025 15:51:39 +0000
Message-ID: <429888.c3148508646@nixpkgs.nixlore.dev>
In-Reply-To: <429888@nixpkgs.nixlore.dev>
References: <429888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429888#issuecomment-3148508646
X-GitHub-Login: fcodes0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that overriding the nativeBuildInputs and the postPatch hooks fixes the error and installs the package correctly.
```
nixpkgs.overlays = [ 
   (final: prev: {
      linux-manual = prev.linux-manual.overrideAttrs (old: {
        nativeBuildInputs = [
          prev.perl
          prev.python3
        ];
        postPatch = ''
          chmod +x scripts/kernel-doc.py scripts/split-man.pl
          patchShebangs --build \
            scripts/kernel-doc.py \
            scripts/split-man.pl
          '';
      });
    })
];
```
