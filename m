From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/system/boot/systemd/initrd.nix: setting `boot.kernel.enable = false;` breaks evaluation of `boot.initrd.systemd`
Date: Tue, 02 Dec 2025 13:06:21 +0000
Message-ID: <467069.c3601950535@nixpkgs.nixlore.dev>
In-Reply-To: <467069@nixpkgs.nixlore.dev>
References: <467069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467069#issuecomment-3601950535
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: my current workaround is setting this:

```nix
{
  # ...
  system.build.kernel.config = {
    isSet = _: false;
  };
  # ...
}
```
