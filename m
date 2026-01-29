From: "khartahk" <khartahk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/immich: allow enabling immich-machine-learning separately
Date: Thu, 29 Jan 2026 17:32:40 +0000
Message-ID: <436487.c3819188957@nixpkgs.nixlore.dev>
In-Reply-To: <436487@nixpkgs.nixlore.dev>
References: <436487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436487#issuecomment-3819188957
X-GitHub-Login: khartahk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm doing just the opposite and only enabling immich then running immich machine learning in a docker container as the images for that provide all the compiled code I need for nvidia gpu. Perhaps I missed something but I had build the machine-learning part and that took a loooong time. To long, that's why I opted to do it this way.

My oci-containers config if it helps perhaps:
```
# Docker container for immich-machine-learning with CUDA support
    # Based on https://docs.immich.app/features/ml-hardware-acceleration
    # The ML service runs standalone and is queried by Immich via HTTP on port 3003
    virtualisation.oci-containers.containers.immich-machine-learning = mkIf (cfg.gpuAcceleration == "nvidia") {
      image = "ghcr.io/immich-app/immich-machine-learning:release-cuda";
      autoStart = true;
      
      environment = {
        # Machine learning service configuration
        MACHINE_LEARNING_WORKERS = toString cfg.machineLearning.workers;
        MACHINE_LEARNING_WORKER_TIMEOUT = toString cfg.machineLearning.timeout;
        MACHINE_LEARNING_CACHE_FOLDER = "/cache";
        # Service listens on port 3003
        IMMICH_HOST = "0.0.0.0";
        IMMICH_PORT = "3003";
      } 
      // optionalAttrs (cfg.machineLearning.deviceIds != null) {
        MACHINE_LEARNING_DEVICE_IDS = cfg.machineLearning.deviceIds;
      }
      // cfg.machineLearning.extraEnv;

      volumes = [
        "${cfg.mediaLocation}/model-cache:/cache:rw"
      ];

      ports = [
        "3003:3003"
      ];

      extraOptions = [
        # NVIDIA GPU support - nvidia-container-toolkit handles device mapping
        "--gpus=all"
      ];
    };
```
