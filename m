From: "inschrift-spruch-raum" <inschrift-spruch-raum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nvidia-container-toolkit:The CDI files automatically generated under WSL will mount the files in the wrong place.
Date: Tue, 23 Dec 2025 10:49:38 +0000
Message-ID: <473545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473545
X-GitHub-Login: inschrift-spruch-raum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I can't use it properly in Docker. After tracing the issue, it seems that the automatically generated CDI files are mounting the libraries in the wrong location.

### Steps to reproduce

```
environment.systemPackages = with pkgs; [
    nvidia-container-toolkit
    nvidia-container-toolkit.tools
];

hardware.nvidia-container-toolkit = {
    enable = true;
    mount-nvidia-executables = false;
    suppressNvidiaDriverAssertion = true;
};
```

### Expected behaviour

Generate the correct CDI.

### Screenshots

_No response_

### Relevant log output

```console
Dec 23 18:42:12 NixOS nvidia-cdi-generator[1375]: time="2025-12-23T18:42:12+08:00" level=info msg="Using /nix/store/xdv0ps2y12sj6sv7mavyfmncgmdcgsy1-nvidia-x11-580.119.02-6.12.63/lib/libnvidia-ml.so.580.119.02"
Dec 23 18:42:12 NixOS nvidia-cdi-generator[1375]: time="2025-12-23T18:42:12+08:00" level=info msg="Using /nix/store/xdv0ps2y12sj6sv7mavyfmncgmdcgsy1-nvidia-x11-580.119.02-6.12.63/lib/libnvidia-sandboxutils.so.580.119.02"
Dec 23 18:42:12 NixOS nvidia-cdi-generator[1375]: ERROR: init 243 result=9time="2025-12-23T18:42:12+08:00" level=warning msg="Failed to init nvsandboxutils: ERROR_NVML_LIB_CALL; ignoring"
Dec 23 18:42:12 NixOS nvidia-cdi-generator[1375]: time="2025-12-23T18:42:12+08:00" level=warning msg="Could not determine driver version: libnvsandboxutils is not available\nfailed to initialize nvml: Driver Not Loaded"
Dec 23 18:42:12 NixOS nvidia-cdi-generator[1375]: time="2025-12-23T18:42:12+08:00" level=info msg="Auto-detected mode as 'wsl'"
Dec 23 18:42:12 NixOS nvidia-cdi-generator[1375]: time="2025-12-23T18:42:12+08:00" level=info msg="Selecting /dev/dxg as /dev/dxg"
Dec 23 18:42:12 NixOS nvidia-cdi-generator[1375]: time="2025-12-23T18:42:12+08:00" level=warning msg="Found multiple driver store paths: [/usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589 /usr/lib/wsl/drivers/u0414773.inf_amd64_c481553f385792e2]"
Dec 23 18:42:12 NixOS nvidia-cdi-generator[1375]: time="2025-12-23T18:42:12+08:00" level=info msg="Using WSL driver store paths: [/usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589 /usr/lib/wsl/drivers/u0414773.inf_amd64_c481553f385792e2]"
Dec 23 18:42:12 NixOS nvidia-cdi-generator[1375]: time="2025-12-23T18:42:12+08:00" level=info msg="Selecting /usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/libcuda.so.1.1 as /usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/libcuda.so.1.1"
Dec 23 18:42:12 NixOS nvidia-cdi-generator[1375]: time="2025-12-23T18:42:12+08:00" level=info msg="Selecting /usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/libcuda_loader.so as /usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/libcuda_loader.so"
Dec 23 18:42:12 NixOS nvidia-cdi-generator[1375]: time="2025-12-23T18:42:12+08:00" level=info msg="Selecting /usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/libnvidia-ptxjitcompiler.so.1 as /usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/libnvidia-ptxjitcompiler.so.1"
Dec 23 18:42:12 NixOS nvidia-cdi-generator[1375]: time="2025-12-23T18:42:12+08:00" level=info msg="Selecting /usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/libnvidia-ml.so.1 as /usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/libnvidia-ml.so.1"
Dec 23 18:42:12 NixOS nvidia-cdi-generator[1375]: time="2025-12-23T18:42:12+08:00" level=info msg="Selecting /usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/libnvidia-ml_loader.so as /usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/libnvidia-ml_loader.so"
Dec 23 18:42:12 NixOS nvidia-cdi-generator[1375]: time="2025-12-23T18:42:12+08:00" level=info msg="Selecting /usr/lib/wsl/lib/libdxcore.so as /usr/lib/wsl/lib/libdxcore.so"
Dec 23 18:42:12 NixOS nvidia-cdi-generator[1375]: time="2025-12-23T18:42:12+08:00" level=info msg="Selecting /usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/libnvdxgdmal.so.1 as /usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/libnvdxgdmal.so.1"
Dec 23 18:42:12 NixOS nvidia-cdi-generator[1375]: time="2025-12-23T18:42:12+08:00" level=info msg="Selecting /usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/nvcubins.bin as /usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/nvcubins.bin"
Dec 23 18:42:12 NixOS nvidia-cdi-generator[1375]: time="2025-12-23T18:42:12+08:00" level=info msg="Selecting /usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/nvidia-smi as /usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/nvidia-smi"
Dec 23 18:42:12 NixOS nvidia-cdi-generator[1375]: time="2025-12-23T18:42:12+08:00" level=info msg="Generated CDI spec with version 1.0.0"
```

### Additional context

/run/cdi/nvidia-container-toolkit.json
```
{
  "cdiVersion": "0.3.0",
  "kind": "nvidia.com/gpu",
  "devices": [
    {
      "name": "all",
      "containerEdits": {
        "deviceNodes": [
          {
            "path": "/dev/dxg"
          }
        ]
      }
    }
  ],
  "containerEdits": {
    "env": [
      "NVIDIA_VISIBLE_DEVICES=void"
    ],
    "hooks": [
      {
        "hookName": "createContainer",
        "path": "/nix/store/vr9ngm7z1lv431vj2j9d7bmjmdp4byz1-nvidia-container-toolkit-1.18.0-tools/bin/nvidia-cdi-hook",
        "args": [
          "nvidia-cdi-hook",
          "update-ldcache",
          "--ldconfig-path",
          "/nix/store/q6wgv06q39bfhx2xl8ysc05wi6m2zdss-glibc-2.40-66-bin/bin/ldconfig",
          "--folder",
          "/usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589",
          "--folder",
          "/usr/lib/wsl/lib"
        ],
        "env": [
          "NVIDIA_CTK_DEBUG=false"
        ]
      }
    ],
    "mounts": [
      {
        "hostPath": "/usr/lib/wsl/lib/libdxcore.so",
        "containerPath": "/usr/lib/wsl/lib/libdxcore.so",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "rbind",
          "rprivate"
        ]
      },
      {
        "hostPath": "/usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/libcuda.so.1.1",
        "containerPath": "/usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/libcuda.so.1.1",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "rbind",
          "rprivate"
        ]
      },
      {
        "hostPath": "/usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/libcuda_loader.so",
        "containerPath": "/usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/libcuda_loader.so",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "rbind",
          "rprivate"
        ]
      },
      {
        "hostPath": "/usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/libnvdxgdmal.so.1",
        "containerPath": "/usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/libnvdxgdmal.so.1",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "rbind",
          "rprivate"
        ]
      },
      {
        "hostPath": "/usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/libnvidia-ml.so.1",
        "containerPath": "/usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/libnvidia-ml.so.1",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "rbind",
          "rprivate"
        ]
      },
      {
        "hostPath": "/usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/libnvidia-ml_loader.so",
        "containerPath": "/usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/libnvidia-ml_loader.so",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "rbind",
          "rprivate"
        ]
      },
      {
        "hostPath": "/usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/libnvidia-ptxjitcompiler.so.1",
        "containerPath": "/usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/libnvidia-ptxjitcompiler.so.1",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "rbind",
          "rprivate"
        ]
      },
      {
        "hostPath": "/usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/nvcubins.bin",
        "containerPath": "/usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/nvcubins.bin",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "rbind",
          "rprivate"
        ]
      },
      {
        "hostPath": "/usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/nvidia-smi",
        "containerPath": "/usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/nvidia-smi",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "rbind",
          "rprivate"
        ]
      },
      {
        "hostPath": "/run/opengl-driver",
        "containerPath": "/run/opengl-driver",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/xdv0ps2y12sj6sv7mavyfmncgmdcgsy1-nvidia-x11-580.119.02-6.12.63",
        "containerPath": "/nix/store/xdv0ps2y12sj6sv7mavyfmncgmdcgsy1-nvidia-x11-580.119.02-6.12.63",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib",
        "containerPath": "/nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib64",
        "containerPath": "/nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib64",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/xdv0ps2y12sj6sv7mavyfmncgmdcgsy1-nvidia-x11-580.119.02-6.12.63/lib",
        "containerPath": "/usr/local/nvidia/lib",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/xdv0ps2y12sj6sv7mavyfmncgmdcgsy1-nvidia-x11-580.119.02-6.12.63/lib",
        "containerPath": "/usr/local/nvidia/lib64",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      }
    ]
  }
}
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87.2-microsoft-standard-WSL2, NixOS, 26.05 (Yarara), 26.05.20251222.ec83794`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos-25.11, nixos-wsl-25.05.tar.gz, nixpkgs"`
 - nixpkgs: `/nix/store/0f7147sajy3mx9ykh0wqm5xww3whw5sg-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)
@ereslibre Thank you

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/473545
