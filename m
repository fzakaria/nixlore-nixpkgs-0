From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.aotriton: fix build with Triton 3.9
Date: Wed, 18 Nov 2026 06:50:47 +0000
Message-ID: <589629.c6971382911@nixpkgs.nixlore.dev>
In-Reply-To: <589629@nixpkgs.nixlore.dev>
References: <589629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589629#issuecomment-6971382911
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 589629 --extra-nixpkgs-config '{
    packageOverrides = pkgs: {
      rocmPackages = pkgs.rocmPackages // {
        aotriton = (pkgs.rocmPackages.aotriton.override {
          gpuTargets = [ "gfx942" ];
        }).overrideAttrs (old: {
          env = (old.env or {}) // {
            AOTRITON_FLASH_BLOCK_DMODEL = "128";
          };
        });
      };
    };
  }' --package rocmPackages.aotriton`
Commit: `ce71e9daad3f784ec24e7cc7a9fd8ba20cc245fd`

---
### `x86_64-linux`

  ✅ 1 package built:

- rocmPackages.aotriton
