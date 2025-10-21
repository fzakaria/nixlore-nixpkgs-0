From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: fix containerd-shim process matching in killall script
Date: Tue, 21 Oct 2025 10:52:43 +0000
Message-ID: <453612.c3425936507@nixpkgs.nixlore.dev>
In-Reply-To: <453612@nixpkgs.nixlore.dev>
References: <453612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453612#issuecomment-3425936507
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries :)

I also tried to do the substitution in one step yesterday and eventually got it working after a lot of trial and error, but the quotation is so crazy that I didn't request a change.

FWIW, this is what I got:

```nix
    substituteInPlace install.sh \
      --replace-fail '"''${K3S_DATA_DIR}"'"'/data/[^/]*/bin/containerd-shim'" \
        '/nix/store/[^/]*k3s-containerd[^/]*/bin/containerd-shim'
```
