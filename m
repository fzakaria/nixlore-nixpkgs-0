From: "lightsabit" <lightsabit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/nvidia-container-toolkit, k3s: document the runtime mode requirement
Date: Sun, 11 Oct 2026 17:10:37 +0000
Message-ID: <572891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572891
X-GitHub-Login: lightsabit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In its default `auto` mode, nvidia-container-runtime generates its own CDI spec for GPUs requested through `NVIDIA_VISIBLE_DEVICES`. On NixOS that fails, since there is no `/etc/ld.so.cache` and the driver libraries are outside the paths the runtime searches:
```
failed to locate versioned driver libraries
```
containerd only reports `OCI runtime create failed ... exit status 2`, which doesn't point at the mode. With `mode = "cdi"` in `/etc/nvidia-container-runtime/config.toml`, the runtime uses the spec this module generates instead. The module writes that file only for the deprecated `virtualisation.docker.enableNvidia`, and nothing documents it for other setups.

This only affects containers that run through nvidia-container-runtime, such as a containerd `nvidia` runtime handler used with NVIDIA's k8s-device-plugin. Requests by CDI name already use the generated spec: `--device nvidia.com/gpu=all` on Docker ≥ 25 or Podman, or a CDI name in `NVIDIA_VISIBLE_DEVICES`.

Changes:
- `hardware.nvidia-container-toolkit.enable`: document the `cdi` mode setting.
- `hardware.nvidia-container-toolkit.device-name-strategy`: in `cdi` mode the runtime resolves `NVIDIA_VISIBLE_DEVICES` IDs as `nvidia.com/gpu=<ID>`. The device plugin passes UUIDs by default, while the module passes a single `--device-name-strategy` (index by default; upstream's default generates both index and uuid names), so GPUs the plugin allocates don't resolve. I checked this with the v1.20.1 runtime against index- and uuid-named specs; my own nodes only request `all`.
- k3s `docs/examples/NVIDIA.md`: a section for setups that use nvidia-container-runtime, covering both points.

I hit this on two NixOS k3s nodes (toolkit 1.20.1, driver 580.173.02). With `mode = "cdi"`, the device plugin and dcgm-exporter have run fine since. The underlying library lookup problem is tracked upstream in NVIDIA/nvidia-container-toolkit#1677.

Related: #288037, #485166

Drafted with AI assistance from my own cluster's diagnosis; reviewed and submitted by me.

## Things done

- Built on platform:
  - [x] x86_64-linux (evaluated: description renders, config evaluates with `enable = true`)
- Tested, as applicable: n/a (documentation only)
- Release Notes: n/a
- [x] Fits CONTRIBUTING.md
- [x] Follows the automation/AI policy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572891
base-commit: d598562efba7ec47c9369723609d7b6e53cf82ea
