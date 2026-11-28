From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.11] openvpn: fix systemd-ask-password detection
Date: Sat, 28 Nov 2026 17:07:48 +0000
Message-ID: <594638.c7242776670@nixpkgs.nixlore.dev>
In-Reply-To: <594638@nixpkgs.nixlore.dev>
References: <594638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594638#issuecomment-7242776670
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, my 26.11 NixOS currently runs with
```nix
  nixpkgs.overlays = [( final: prev: {
    openvpn = (prev.openvpn.overrideAttrs { systemdLibs = final.systemd; }).overrideDerivation (_:{
      SYSTEMD_ASK_PASSWORD = "${final.systemd}/bin/systemd-ask-password";
    });
  })];
```
