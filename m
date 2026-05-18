From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluetooth: broken by unrelated commit
Date: Mon, 18 May 2026 18:06:55 +0000
Message-ID: <521528.c4480486577@nixpkgs.nixlore.dev>
In-Reply-To: <521528@nixpkgs.nixlore.dev>
References: <521528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521528#issuecomment-4480486577
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS configuration workaround while we wait for the fix to come from upstream. I've checked this fixes this error on my system.

```
  boot.kernelPatches = [
    {
      name = "Bluetooth: btmtk: accept too short WMT FUNC_CTRL events";
      patch = pkgs.fetchurl {
        url = "https://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth-next.git/patch/?id=162b1adeb057d28ad84fd8a03f3c50cf08db5c62";
        hash = "sha256-ij0hQmC0U++AdXWQy6nycnDe6z4yaMoQIrSiLal5DHc=";
      };
    }
  ];
```
