From: "Pizmovc" <Pizmovc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.wyoming.piper.<name>.useCuda` uses unknown option `config.cudaSupport`
Date: Wed, 24 Sep 2025 08:22:35 +0000
Message-ID: <444597.c3327169749@nixpkgs.nixlore.dev>
In-Reply-To: <444597@nixpkgs.nixlore.dev>
References: <444597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444597#issuecomment-3327169749
X-GitHub-Login: Pizmovc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I tried to check a few things to help with debugging this.

I am using the package from the linked PR in my `wyiming-piper` systemd unit:
```
ExecStart="/nix/store/ip6y7b04ay3hwmws2wkh8c0aj19lfdzx-wyoming-piper-2.0.0/bin/wyoming-piper
```
The last good known nixpkgs commit for me is `c23193b943c6c689d70ee98ce3128239ed9e32d1` from the `nixos-unstable` branch. And I tried updating today and got `554be6495561ff07b6c724047bdd7e0716aa7b46` commit, which does not work. But this one includes your MR as shown above.

Here is my whole module for wyoming:

wyoming.nix
```nix
{
  lib,
  config,
  pkgs,
  ...
}:
with lib;

let
  cfg = config.my.services.wyoming;
  whisperServerName = "myWhisperServer";
in
{
  options.my.services.wyoming = with types; {
    enable = mkEnableOption "wyoming";

    address = mkOption {
      type = str;
      default = "0.0.0.0";
    };

    piperPort = mkOption {
      type = int;
      default = 10200;
    };

    whisperPort = mkOption {
      type = int;
      default = 10400;
    };
  };

  config = mkIf cfg.enable {
    services.wyoming = {
      faster-whisper.package = pkgs.wyoming-faster-whisper.override {
        # Override python3Packages to include faster-whisper with Pascal GPU compatible cuDNN 9.8
        python3Packages = pkgs.python3Packages.override {
          overrides = final: prev: {
            faster-whisper = prev.faster-whisper.override {
              ctranslate2 = prev.ctranslate2.override {
                ctranslate2-cpp = pkgs.ctranslate2.override {
                  withCUDA = true;
                  withCuDNN = true;
                  cudaPackages = pkgs.cudaPackages // {
                    cudnn = pkgs.cudaPackages.cudnn_9_8;
                  };
                };
              };
            };
          };
        };
      };
      piper.servers.myPiperServer = {
        enable = true;
        uri = "tcp://${cfg.address}:${toString cfg.piperPort}";
        # Name of the voice model to use. See the following website for samples: https://rhasspy.github.io/piper-samples/
        voice = "en_US-ryan-high";
        useCUDA = true;
      };

      faster-whisper.servers."${whisperServerName}" = {
        enable = true;
        model = "distil-large-v3";
        uri = "tcp://${cfg.address}:${toString cfg.whisperPort}";
        initialPrompt = ''
          This is a command that a Home Assistant user is using to control their home.
          They will try to control the lights, vacuum, A/C.
          They will also ask question about the state of their home devices and sensors.
        '';
        language = "en";

        # Determines the platform faster-whisper is run on. One of "cpu", "cuda", "auto"
        device = "cuda";
      };
    };

    # TODO: Remove these overrides as they should not be needed
    systemd.services."wyoming-faster-whisper-${whisperServerName}" = {
      environment = {
        HF_HUB_CACHE = lib.mkForce "/var/lib/wyoming/faster-whisper/cache";
        HF_TOKEN_PATH = lib.mkForce "/var/lib/wyoming/faster-whisper/cache";
      };
      serviceConfig = {
        SystemCallFilter = lib.mkForce [ ];
        SystemCallArchitectures = lib.mkForce [ ];
        DynamicUser = lib.mkForce false;
        User = lib.mkForce "root";
        MemoryDenyWriteExecute = lib.mkForce false;
        PrivateUsers = lib.mkForce false;
        ProtectHome = lib.mkForce false;
        ProtectKernelTunables = lib.mkForce false;
        RestrictNamespaces = lib.mkForce false;
      };
    };

    networking.firewall.allowedTCPPorts = [
      cfg.piperPort
      cfg.whisperPort
    ];
  };
}
```
As you can see I've had to do a few overrides to get the services working on my NVidia 1070. Not sure if its relevant.

On my host I am using the stable NVidia drivers:
```nix
[...]
  environment.systemPackages = with pkgs; [
    [...]
    cudatoolkit
  ];
[...]
  # Graphics
  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [
    "amdgpu"
    "nvidia"
  ];
  hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.stable;
  hardware.nvidia.open = false;
  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.cudaSupport  = true;
```
Let me know if there is anything else I can provide.
