From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multios-usb: init at 0.14.2
Date: Sun, 04 Oct 2026 11:28:45 +0000
Message-ID: <563389.c5979459194@nixpkgs.nixlore.dev>
In-Reply-To: <563389@nixpkgs.nixlore.dev>
References: <563389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563389#issuecomment-5979459194
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remark: to get a working install stick for NixOS, i had to flash with `fat32` filesystem, which in turn requires specific `tar` configuration:

```bash
sudo env TAR_OPTIONS=--no-same-owner multios-usb -f fat32 "$DEVICE"
```

(the above was found with AI assisance)

With this I had a booting stick, but it didn't detect the NixOS ISO. I was able to fix it by adding this to the ISO's configuration, which triggers a warning that it soon won't work:

```nix
boot.initrd.systemd.enable = false;
```

If there's a better workaround (ie which won't break soon) I'd be glad to know.
