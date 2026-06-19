From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rpi-imager: Startup failure on 26.05, x86_64-linux
Date: Fri, 19 Jun 2026 12:18:03 +0000
Message-ID: <529793.c4751476954@nixpkgs.nixlore.dev>
In-Reply-To: <529793@nixpkgs.nixlore.dev>
References: <529793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529793#issuecomment-4751476954
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

THis issue has been fixed upstream in https://github.com/raspberrypi/rpi-imager/commit/a4a2d3f402c20daf76a15d18acb22f6be6810b35 via https://github.com/raspberrypi/rpi-imager/pull/1634 , however no version release containing this patch exists so far. Pulling in the patch manually fixes the package:

```nix
prev.rpi-imager.overrideAttrs (old: {
  patches = (old.patches or [ ]) ++ [
    (prev.fetchpatch {
      name = "add-material-import.patch";
      url = "https://github.com/raspberrypi/rpi-imager/commit/a4a2d3f402c20daf76a15d18acb22f6be6810b35.patch";
      hash = "sha256-n0AwancP8oY/sUUQtmuznfgeYkf+eXrHC1uzx41OclE=";
    })
  ];
})
```
