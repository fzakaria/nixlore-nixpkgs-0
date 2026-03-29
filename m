From: "minhtrancccp" <minhtrancccp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6.6's Spectacle OCR not working despite tesseract being installed.
Date: Sun, 29 Mar 2026 01:54:37 +0000
Message-ID: <491913.c4149218108@nixpkgs.nixlore.dev>
In-Reply-To: <491913@nixpkgs.nixlore.dev>
References: <491913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491913#issuecomment-4149218108
X-GitHub-Login: minhtrancccp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fyi, the upstream issue is about [how `spectacle` matches all the names of `tesseract` library on different distros](https://bugs.kde.org/show_bug.cgi?id=516162#c9)

if anyone needs a hotfix, use a patch, e.g.:

```nix
((pkgs.kdePackages.spectacle.override { tesseractLanguages = null; }).overrideAttrs {
  patches = [
    (pkgs.fetchpatch {
      url = "https://raw.githubusercontent.com/getsolus/packages/9c22e23a2407d11810d00e497d6843cc92230dc6/packages/s/spectacle/files/0001-Revert-Fix-tesseract-not-being-found-on-Fedora.patch";
      hash = "sha256-fZsqXGViN9YsQbXAJ2K44R2upnLbOhL2+8ZHfIA3/Xc=";
    })
  ];
})
```
