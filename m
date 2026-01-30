From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.miopen: strip dependency on prebuilt kernels for hardware that's not requested
Date: Fri, 30 Jan 2026 18:06:09 +0000
Message-ID: <484006.c3824988125@nixpkgs.nixlore.dev>
In-Reply-To: <484006@nixpkgs.nixlore.dev>
References: <484006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484006#issuecomment-3824988125
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Separate PR please. We might not want to do that right now:

- amdgpu module probably isn't the right place by convention
  - applying an overlay in a module is unusual
  - we could lift how cuda does it with a nixpkgs config entry for the ISA to be more discoverable / less divergence
    - [cuda has two top level config options](https://github.com/NixOS/nixpkgs/blob/5627f37ecb7867cf956dabae93ccf330e9412493/pkgs/top-level/config.nix#L286-L316)
    - [cuda has pkgsForCudaArch](https://github.com/NixOS/nixpkgs/blob/5627f37ecb7867cf956dabae93ccf330e9412493/pkgs/top-level/variants.nix#L133C1-L152C5) to allow `pkgsForCudaArch.sm_90a.python3Packages.torch` as an attr-only way to access pytorch for sm_90a.
- Currently, rebuilding for a specific ISA involves rebuilding so many layers of host + ISA code that it's not a good UX and most people don't have the build resources to do it anyway
- There are upcoming big changes to how offload code is shipped/built to split it per ISA when [kpacks land that mean we'll probably want to radically change things up](https://github.com/ROCm/TheRock/blob/main/docs/rfcs/RFC0008-Multi-Arch-Packaging.md) so that offload builds are per ISA and separate and that host builds can be cached independently. This would be able to have good UX, and have cache hits for the ISA derivations, but likely requires rethinking things fairly significantly.

If we do change anything now it seems nicer to mirror the CUDA interface there; I'm pretty uncertain whether we should hold off with kpacks coming soon, since if we introduce a nice interface for this but it isn't compatible with how kpacks will work that'll be more churn for everyone.

Probably a good time for a tracking / planning issue for the upcoming kpack changes.
