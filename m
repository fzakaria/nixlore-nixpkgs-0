From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.ollama: starts before gfx card is online
Date: Wed, 25 Feb 2026 23:12:50 +0000
Message-ID: <487054.c3962785061@nixpkgs.nixlore.dev>
In-Reply-To: <487054@nixpkgs.nixlore.dev>
References: <487054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487054#issuecomment-3962785061
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had the same issue and fixed it locally in my config by introducing a new systemd target that triggers ollama only when all cards are online (you need to specify a list of uuids). Maybe we should upstream something like that? We'd need to choose a generic name so we can reuse it with AMD gpus or other vendors, but I guess some other services would benefit from such a target, too.

In case anyone needs the unit definitions for now:
```nix
systemd.targets.nvidia-ready = {
  description = "NVIDIA driver initialized and ready";
  wantedBy = [ "multi-user.target" ];
};
systemd.services.nvidia-ready = {
  description = "Wait until NVIDIA GPUs are usable";

  before = [ "nvidia-ready.target" ];
  wantedBy = [ "nvidia-ready.target" ];

  after = [ "systemd-modules-load.service" ];
  wants = [ "systemd-modules-load.service" ];

  path = [
    config.hardware.nvidia.package
    pkgs.gnugrep
  ];

  serviceConfig = {
    Type = "oneshot";
    TimeoutStartSec = "120";
    RestartSec = "60";
  };

  script = ''
    echo "Waiting for NVIDIA GPUs..."

    EXPECTED_UUIDS=(
      "GPU-36edecae-1d42-dca5-ab0f-89f7287743dd"
      "GPU-a29946ab-ad82-62bc-6c5a-a06bab6bb799"
    )

    for i in $(seq 1 60); do
      # Get currently visible UUIDs
      FOUND_UUIDS=$(nvidia-smi -L | grep -o 'GPU-[0-9a-f-]*')

      # Check if all expected UUIDs are present
      ALL_PRESENT=1
      for uuid in "''${EXPECTED_UUIDS[@]}"; do
        if ! grep -q "$uuid" <<< "$FOUND_UUIDS"; then
          ALL_PRESENT=0
          break
        fi
      done

      if [[ "$ALL_PRESENT" -eq 1 ]]; then
        echo "All expected GPUs detected:"
        echo "$FOUND_UUIDS"
        exit 0
      fi

      sleep 2
    done

    echo "Timed out waiting for GPUs."
    exit 1
  '';
};

systemd.services.ollama = {
  wantedBy = lib.mkForce [ "nvidia-ready.target" ];

  requires = [ "nvidia-ready.target" ];
  after = [ "nvidia-ready.target" ];
};
```
