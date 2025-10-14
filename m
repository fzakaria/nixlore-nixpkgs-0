From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia-container-toolkit: CDI generator may run before NVIDIA driver is loaded
Date: Tue, 14 Oct 2025 15:28:25 +0000
Message-ID: <451912.c3402428635@nixpkgs.nixlore.dev>
In-Reply-To: <451912@nixpkgs.nixlore.dev>
References: <451912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451912#issuecomment-3402428635
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taha-yassine I cannot reproduce this issue, it's working fine for me. This might be a race condition.

> As a consequence, /var/run/cdi/nvidia.yaml is not generated, and containers that rely on --device=nvidia.com/gpu=all fail with: docker: Error response from daemon: CDI device injection failed: unresolvable CDI devices nvidia.com/gpu=all.

As a note, NixOS does not generate `/var/run/cdi/nvidia.yaml` but `/var/run/cdi/nvidia-container-toolkit.json`.

@taha-yassine channels are a bit funny: are you using them for anything?

```
channels(root): "nixos-23.11, unstable"
```

> The CDI generator service should reliably generate the NVIDIA CDI spec after the driver is loaded, without requiring manual intervention.

This can certainly be done, even on the cdi-generator script itself, I just have to check what indicates that the driver is loaded. If you happen to find out it will help a lot.
