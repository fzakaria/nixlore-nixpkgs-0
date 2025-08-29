From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 29 Aug 2025 22:13:32 +0000
Message-ID: <437723.c3238404906@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#issuecomment-3238404906
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have an example flake you can post? Also, have you set `config.allowUnfree` to true? See https://nixos.org/manual/nixpkgs/stable/#cuda-configuring-nixpkgs-for-cuda for an example (though it uses the more specific `allowUnfreePredicate`).

With this PR, I can do

```
NIXPKGS_CONFIG=~/.config/nixpkgs/config-sm89.nix nix build --impure .#cudaPackages.saxpy
```

where `~/.config/nixpkgs/config-sm89.nix` is

```nix
{
  allowUnfree = true;
  cudaCapabilities = [ "8.9" ];
  cudaSupport = true;
}
```
