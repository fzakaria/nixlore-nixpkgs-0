From: "diwangs" <diwangs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Thu, 02 Jul 2026 02:57:59 +0000
Message-ID: <537215.c4861772532@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-4861772532
X-GitHub-Login: diwangs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've successfully run Cowork in my setup (GNOME 50.2) by enabling kvm virtualization, enabling `vhost_vsock` module, and overwriting the hardcoded firmware path. I believe Claude Desktop only have two locations defining the firmware path in the asar file (one for `OVMF`, one for `virtiofsd`), so in my setup I have an overlay that has this snippet:

```
substituteInPlace "path/to/extracted/index.js" \
  --replace-warn \
    '["/usr/share/OVMF/OVMF_CODE_4M.fd","/usr/share/OVMF/OVMF_CODE.fd"]' \
    '["${final.OVMF.fd}/FV/OVMF_CODE.fd"]' \
  --replace-warn \
    '["/usr/libexec/virtiofsd","/usr/bin/virtiofsd"]' \
    '["${final.virtiofsd}/bin/virtiofsd"]'
```
> Full overlay [here](https://github.com/diwangs/nixos-config/blob/main/package/overlay/claude-desktop/patch/vm-path.nix)

While it does work, I also notice that Claude Desktop ships an Electron binary with `EnableEmbeddedAsarIntegrityValidation` flag turned on, which is supposed to reject this type of modification. In reality though, Anthropic does not include an integrity descriptor, so this flag is effectively a no-op ...for now.

Perhaps we also need to repackage it with `nixpkgs`-sourced Electron (like [patrickjaja/claude-desktop-bin](https://github.com/patrickjaja/claude-desktop-bin/blob/master/packaging/nix/package.nix) or [aaddrick/claude-desktop-debian](https://github.com/aaddrick/claude-desktop-debian/blob/main/nix/claude-desktop.nix)) that has the flag turned off to make it more robust at the cost of making it less faithful to the original.
