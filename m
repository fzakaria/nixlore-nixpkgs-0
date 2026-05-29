From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prometheus-libvirt-exporter: missing meta.mainProgram attribute causes failure to start on NixOS
Date: Fri, 29 May 2026 21:56:13 +0000
Message-ID: <483772.c4580189160@nixpkgs.nixlore.dev>
In-Reply-To: <483772@nixpkgs.nixlore.dev>
References: <483772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483772#issuecomment-4580189160
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,
I think this is resolved by https://github.com/NixOS/nixpkgs/commit/a641c717ae4a35500368af8b7f6da7bea0bc4b20 in https://github.com/NixOS/nixpkgs/pull/478425

In nixos v25.11 you can use this overlay as a workaround:

```
nixpkgs.overlays = [
  (_final: prev: {
    prometheus-libvirt-exporter = prev.prometheus-libvirt-exporter.overrideAttrs (old: {
      meta = old.meta // {
        mainProgram = "libvirt-exporter";
      };
    });
  })
];

```
