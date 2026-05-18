From: "nic11" <nic11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6.6's Spectacle OCR not working despite tesseract being installed.
Date: Mon, 18 May 2026 11:46:13 +0000
Message-ID: <491913.c4477337623@nixpkgs.nixlore.dev>
In-Reply-To: <491913@nixpkgs.nixlore.dev>
References: <491913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491913#issuecomment-4477337623
X-GitHub-Login: nic11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue mentioned by @minhtrancccp seems to have been resolved. Can confirm this works (albeit the output isn't quite right, but that's probably some Tesseract issue that I have):
```nix
  nixpkgs.overlays = [
    (final: prev: {
      kdePackages = prev.kdePackages.overrideScope (
        kdeFinal: kdePrev: {
          # https://github.com/NixOS/nixpkgs/issues/491913
          spectacle = kdePrev.spectacle.override {
            tesseractLanguages = [
              "eng"
              "jpn"
              "jpn_vert"
              "rus"
              # UPD: you can also specify null, which seems to prevent rebuilds:
              # https://github.com/NixOS/nixpkgs/issues/315039#issuecomment-2598883311
            ];
          };
        }
      );
    })
  ];
```
https://github.com/user-attachments/assets/766cc0ad-d7bb-4ab9-bc67-4cdbea6cad15
