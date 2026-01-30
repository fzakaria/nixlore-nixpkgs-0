From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: nvidia container runtime (--gpus all) broken on NixOS 25.11 and master
Date: Fri, 30 Jan 2026 22:26:05 +0000
Message-ID: <467809.c3826087724@nixpkgs.nixlore.dev>
In-Reply-To: <467809@nixpkgs.nixlore.dev>
References: <467809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467809#issuecomment-3826087724
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @elezar for the heads up on https://github.com/NixOS/nixpkgs/pull/485166#issuecomment-3824419274; @talyz: can you check whether this fixes the issue for you with the latest nvidia-container-toolkit available in nixpkgs? It's now stable for me without any crashes, looks like `auto` was triggering that.

https://gist.github.com/ereslibre/5d77a90ac731ea7cb03786b985950b2d

```
❯ DOCKER_HOST=unix:///var/run/docker.sock docker run --rm --gpus all ubuntu:latest nvidia-smi -L
GPU 0: NVIDIA GeForce RTX 4090 (UUID: GPU-c475e08b-0cc5-f5aa-4326-99699429b449)
GPU 1: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-5cca1a6f-7cee-b649-40f0-2d3ecb0aa207)
```

My relevant NixOS config:

```nix
virtualisation.docker.enableNvidia = true;
hardware = {
  graphics.enable32Bit = true;
  nvidia = {
    nvidiaPersistenced = true;
    open = false;
  };
  nvidia-container-toolkit.enable = true;
};
```
