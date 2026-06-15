From: "biancafurstenau" <biancafurstenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/bluetooth: Bluetooth adapters missing
Date: Mon, 15 Jun 2026 12:01:26 +0000
Message-ID: <530344.c4707701986@nixpkgs.nixlore.dev>
In-Reply-To: <530344@nixpkgs.nixlore.dev>
References: <530344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530344#issuecomment-4707701986
X-GitHub-Login: biancafurstenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this seems to affect very few people, if any other NixOS user is affected, applying patch [5917dd39](https://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth-next.git/commit/?id=5917dd39db2bfc8b1b4c6ea8ed99adb4badef707) from bluetooth-next is a workaround until it gets fixed properly (e.g. by the patch landing in mainline and propagating to nixpkgs):

```nix
  boot.kernelPatches = [
    {
      name = "bluetooth-patch";
      patch = (pkgs.fetchurl {
        url = "https://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth-next.git/patch/?id=5917dd39db2bfc8b1b4c6ea8ed99adb4badef707";
        hash = "sha256-cK0gjBNx4tafXT6xLFFb8C54O7n9gTvJJkkpWw20bXo=";
      });
    }
  ];
```
