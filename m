From: "HeyangQin" <HeyangQin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hardware.nvidia-container-toolkit.mounts: default mountOptions should include rprivate
Date: Tue, 12 May 2026 22:27:13 +0000
Message-ID: <519565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519565
X-GitHub-Login: HeyangQin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos/modules/services/hardware/nvidia-container-toolkit/default.nix` defaults `mountOptions` to `[ "ro" "nosuid" "nodev" "bind" ]`. The mounts that `nvidia-ctk cdi generate` itself emits all carry `rprivate` (added in [NVIDIA/nvidia-container-toolkit#980](https://github.com/NVIDIA/nvidia-container-toolkit/pull/980) for exactly the propagation reason below), so a user-supplied entry via this module ends up being the one mount in the resulting CDI spec without it.

### Why it matters

When `hostPath` lives on a host filesystem in a `shared` peer group (the systemd default for `/`), the user-supplied mount lands in the container still `shared`. Any later `rbind` *under* that path — including `nvidia-ctk`'s own auto-discovered per-library file mounts when the user-supplied entry is the driver lib directory — propagates to the host on the bind syscall. The per-file mount's own `rprivate` is applied as a second `mount(MS_PRIVATE)` call after the bind, so it only privatizes the container's copy; the host already received one. With a `mountPropagation: Bidirectional` hostPath of `/` elsewhere in the pod (a common shape for privileged node-level DaemonSets), each GPU-container start back-propagates ~30 overlay mounts onto the host's driver-lib paths, and a crash-looping container compounds it via the shared peer group until `runc create` returns `ENOSPC` at `fs.mount-max`.

### Reproduce

NixOS host with `hardware.nvidia-container-toolkit.enable = true`, containerd runtime `mode = "cdi"`, and:

```nix
hardware.nvidia-container-toolkit.mounts = [
  { hostPath = "${lib.getLib config.hardware.nvidia.package}/lib";
    containerPath = "/usr/local/nvidia/lib"; }
];
```

plus a Kubernetes pod that has `mountPropagation: Bidirectional` on a hostPath of `/` and `NVIDIA_VISIBLE_DEVICES` set. Restart that pod's container ~10 times; `wc -l /proc/1/mountinfo` on the host grows in 30·(2ⁿ−1) steps per nvidia `.so` path, all `shared:N` overlay entries.

### Proposed change

Add `"rprivate"` to the default `mountOptions` — same rationale as nvidia-container-toolkit#980, applied to the module's injection path. Users who need shared propagation can still override per-entry.

```diff
   mountOptions = lib.mkOption {
     default = [
       "ro"
       "nosuid"
       "nodev"
       "bind"
+      "rprivate"
     ];
```

Happy to send the PR if this direction looks right.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/519565
