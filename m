From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cuda_compat: failed to build after nixpkgs update
Date: Wed, 05 Nov 2025 18:46:54 +0000
Message-ID: <458799.c3492790993@nixpkgs.nixlore.dev>
In-Reply-To: <458799@nixpkgs.nixlore.dev>
References: <458799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458799#issuecomment-3492790993
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't worry, there's a learning curve.

I'm unable to reproduce on `master` (5be4721b6302e189fa5d28ae449c37d62db65f0a) -- there have been a number of changes recently to CUDA so maybe you got a bad commit.

```console
$ NIXPKGS_CONFIG=~/.config/nixpkgs/config-sm_89.nix nix derivation show --recursive --impure .#nvtopPackages.nvidia | jq 'keys[]' -r | rg "cuda-merged"
qgskkrfbvh21dq5zi9hc7zgasp5jdpfi-cuda-merged-12.8.drv
$ NIXPKGS_CONFIG=~/.config/nixpkgs/config-sm_89.nix nix derivation show --recursive --impure .#nvtopPackages.nvidia | jq 'keys[]' -r | rg "cuda-compat"
```

where `~/.config/nixpkgs/config-sm_89.nix` is

```nix
{
  allowUnfree = true;
  cudaSupport = true;
  cudaCapabilities = [ "8.9" ];
}
```

Make sure you're importing and configuring Nixpkgs correctly to enable CUDA support, or at least going through `pkgsCuda`: https://github.com/NixOS/nixpkgs/issues/456928#issuecomment-3468439801.

Let me know if that fixes it.
