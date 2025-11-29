From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cuda_compat-12.8
Date: Sat, 29 Nov 2025 03:30:52 +0000
Message-ID: <465920.c3590950629@nixpkgs.nixlore.dev>
In-Reply-To: <465920@nixpkgs.nixlore.dev>
References: <465920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465920#issuecomment-3590950629
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ConnorBaker returning on 25.05 cancel problem.
configuration.nix:
```
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware = {
    graphics.enable = true;
    nvidia = {
      modesetting.enable = true;
      package = config.boot.kernelPackages.nvidiaPackages.stable;
      open = false;  # Closed-source driver recommended for CUDA
      nvidiaSettings = true;
      gsp.enable = true;
      #prime.offload.enable = true;
    };
  };

  nixpkgs.config = {
    allowUnfree = true;
    cudaSupport = true;
    nvidia.acceptLicense = true;
  };
environment.systemPackages = with pkgs; [
  ...
  (pkgs.gpufetch.override { cudaSupport = true; })
];
  services.ollama = {
    enable = true;
    acceleration = "cuda";
    environmentVariables = {
      OLLAMA_HOST = "http://192.168.0.100:11434";
    };
    host = "192.168.0.100";
    openFirewall = true;
  };
```
and cuda_compat really isn't with 25.05 (nix-tree)
https://github.com/user-attachments/assets/316d6e87-2dcf-46ef-8c93-f9df5aa7135d

lspci
```
02:00.0 3D controller: NVIDIA Corporation GP106 [P106-100] (rev a1)
        Subsystem: Device 888a:106b
        Flags: bus master, fast devsel, latency 0, IRQ 45, IOMMU group 2
        Memory at fd000000 (32-bit, non-prefetchable) [size=16M]
        Memory at c0000000 (64-bit, prefetchable) [size=256M]
        Memory at d0000000 (64-bit, prefetchable) [size=32M]
        Capabilities: <access denied>
        Kernel driver in use: nvidia
        Kernel modules: nvidiafb, nouveau, nvidia_drm, nvidia
```
exactly building:
```
sudo nix-channel --remove nixos
sudo nix-channel --add https://channels.nixos.org/nixos-25.11 nixos
sudo nix-channel --update
sudo nixos-rebuild switch --upgrade -v
```
and error with cuda_compat...
