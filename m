From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-full: 2.0.3 -> 2.1.1
Date: Mon, 13 Apr 2026 05:43:49 +0000
Message-ID: <500658.c4234117814@nixpkgs.nixlore.dev>
In-Reply-To: <500658@nixpkgs.nixlore.dev>
References: <500658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500658#issuecomment-4234117814
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Passes [nixos-lima](https://github.com/nixos-lima/nixos-lima) CI: https://github.com/nixos-lima/nixos-lima/actions/runs/24319901611

Actually, I should have qualified this. The configuration I am using is:

```
        devShells.default = pkgs.mkShell {
          packages = [
            pkgs.qemu
            (pkgs-unstable.lima.override {
              withAdditionalGuestAgents = true;
              qemu = pkgs.qemu;
            })
          ];
        };
```

where `pkgs` is `nixpkgs/nixos-25.11`. I was seeing stability issues in QEMU from current `nixpkgs-unstable`.
