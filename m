From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mtkclient: 2.1.2 -> 2.1.4.1 (+ udev, desktop item)
Date: Fri, 13 Mar 2026 12:59:56 +0000
Message-ID: <497644.c4054914862@nixpkgs.nixlore.dev>
In-Reply-To: <497644@nixpkgs.nixlore.dev>
References: <497644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497644#issuecomment-4054914862
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mtkclient also requires kamakiri patch for the kernel, I think we can introduce something like

```nix
programs.mtkclient = {
  enable = true;
  package = pkgs.mtkclient;
  enableKamakiri = true;
};
```

Where kamakiri is a tiny Coccinelle patch for user's current kernel:
https://github.com/dmfrpro/nixos-blueprint/blob/master/hosts/zephyrus/kernel/kamakiri.cocci

Applied at, for example, postPatch:
https://github.com/dmfrpro/nixos-blueprint/blob/master/hosts/zephyrus/kernel/linux-g14.nix#L61
