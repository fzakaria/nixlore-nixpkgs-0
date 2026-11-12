From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.nvidia: add options for 4th gen NVSwitch config
Date: Thu, 12 Nov 2026 11:07:09 +0000
Message-ID: <570795.c6821906282@nixpkgs.nixlore.dev>
In-Reply-To: <570795@nixpkgs.nixlore.dev>
References: <570795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570795#issuecomment-6821906282
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works like a charme with GLM-5.3 inference. Here some evidence:

nvidia-smi
```
[root@gpustack-worker-03:~]# nvidia-smi 
Thu Nov 12 11:01:53 2026       
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 590.48.01              Driver Version: 590.48.01      CUDA Version: 13.1     |
+-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  NVIDIA B200                    On  |   00000000:03:00.0 Off |                    0 |
| N/A   29C    P0            242W / 1000W |   94052MiB / 183359MiB |      0%      Default |
|                                         |                        |             Disabled |
+-----------------------------------------+------------------------+----------------------+
|   1  NVIDIA B200                    On  |   00000000:13:00.0 Off |                    0 |
| N/A   35C    P0            244W / 1000W |   94052MiB / 183359MiB |      0%      Default |
|                                         |                        |             Disabled |
+-----------------------------------------+------------------------+----------------------+
|   2  NVIDIA B200                    On  |   00000000:63:00.0 Off |                    0 |
| N/A   29C    P0            230W / 1000W |   94052MiB / 183359MiB |      0%      Default |
|                                         |                        |             Disabled |
+-----------------------------------------+------------------------+----------------------+
|   3  NVIDIA B200                    On  |   00000000:73:00.0 Off |                    0 |
| N/A   34C    P0            240W / 1000W |   94052MiB / 183359MiB |      0%      Default |
|                                         |                        |             Disabled |
+-----------------------------------------+------------------------+----------------------+
|   4  NVIDIA B200                    On  |   00000000:83:00.0 Off |                    0 |
| N/A   30C    P0            238W / 1000W |   94052MiB / 183359MiB |      0%      Default |
|                                         |                        |             Disabled |
+-----------------------------------------+------------------------+----------------------+
|   5  NVIDIA B200                    On  |   00000000:93:00.0 Off |                    0 |
| N/A   35C    P0            240W / 1000W |   94052MiB / 183359MiB |      0%      Default |
|                                         |                        |             Disabled |
+-----------------------------------------+------------------------+----------------------+
|   6  NVIDIA B200                    On  |   00000000:E3:00.0 Off |                    0 |
| N/A   30C    P0            237W / 1000W |   94052MiB / 183359MiB |      0%      Default |
|                                         |                        |             Disabled |
+-----------------------------------------+------------------------+----------------------+
|   7  NVIDIA B200                    On  |   00000000:F3:00.0 Off |                    0 |
| N/A   36C    P0            238W / 1000W |   94052MiB / 183359MiB |      0%      Default |
|                                         |                        |             Disabled |
+-----------------------------------------+------------------------+----------------------+
```
nvidia-smi topo -m
```
+-----------------------------------------------------------------------------------------+
| Processes:                                                                              |
|  GPU   GI   CI              PID   Type   Process name                        GPU Memory |
|        ID   ID                                                               Usage      |
|=========================================================================================|
|    0   N/A  N/A           26055      C   VLLM::Worker_TP0                      94040MiB |
|    1   N/A  N/A           26056      C   VLLM::Worker_TP1                      94040MiB |
|    2   N/A  N/A           26057      C   VLLM::Worker_TP2                      94040MiB |
|    3   N/A  N/A           26058      C   VLLM::Worker_TP3                      94040MiB |
|    4   N/A  N/A           26059      C   VLLM::Worker_TP4                      94040MiB |
|    5   N/A  N/A           26060      C   VLLM::Worker_TP5                      94040MiB |
|    6   N/A  N/A           26061      C   VLLM::Worker_TP6                      94040MiB |
|    7   N/A  N/A           26062      C   VLLM::Worker_TP7                      94040MiB |
+-----------------------------------------------------------------------------------------+

[root@gpustack-worker-03:~]# nvidia-smi topo -m
        GPU0    GPU1    GPU2    GPU3    GPU4    GPU5    GPU6    GPU7    NIC0    NIC1    CPU Affinity    NUMA Affinity   GPU NUMA ID
GPU0     X      NV18    NV18    NV18    NV18    NV18    NV18    NV18    NODE    SYS     0-63,128-191    0               N/A
GPU1    NV18     X      NV18    NV18    NV18    NV18    NV18    NV18    NODE    SYS     0-63,128-191    0               N/A
GPU2    NV18    NV18     X      NV18    NV18    NV18    NV18    NV18    NODE    SYS     0-63,128-191    0               N/A
GPU3    NV18    NV18    NV18     X      NV18    NV18    NV18    NV18    NODE    SYS     0-63,128-191    0               N/A
GPU4    NV18    NV18    NV18    NV18     X      NV18    NV18    NV18    SYS     NODE    64-127,192-255  1               N/A
GPU5    NV18    NV18    NV18    NV18    NV18     X      NV18    NV18    SYS     NODE    64-127,192-255  1               N/A
GPU6    NV18    NV18    NV18    NV18    NV18    NV18     X      NV18    SYS     NODE    64-127,192-255  1               N/A
GPU7    NV18    NV18    NV18    NV18    NV18    NV18    NV18     X      SYS     NODE    64-127,192-255  1               N/A
NIC0    NODE    NODE    NODE    NODE    SYS     SYS     SYS     SYS      X      SYS
NIC1    SYS     SYS     SYS     SYS     NODE    NODE    NODE    NODE    SYS      X 

Legend:

  X    = Self
  SYS  = Connection traversing PCIe as well as the SMP interconnect between NUMA nodes (e.g., QPI/UPI)
  NODE = Connection traversing PCIe as well as the interconnect between PCIe Host Bridges within a NUMA node
  PHB  = Connection traversing PCIe as well as a PCIe Host Bridge (typically the CPU)
  PXB  = Connection traversing multiple PCIe bridges (without traversing the PCIe Host Bridge)
  PIX  = Connection traversing at most a single PCIe bridge
  NV#  = Connection traversing a bonded set of # NVLinks

NIC Legend:

  NIC0: mlx5_0
  NIC1: mlx5_5
```
nvidia-fabricmanager logs
```
[root@gpustack-worker-03:~]# journalctl -xefu nvidia-fabricmanager.service 
Nov 12 10:42:35 gpustack-worker-03 nvidia-fabricmanager-start[6750]: Started "Nvidia NVLink Subnet Manager"
Nov 12 10:42:35 gpustack-worker-03 OpenSM[7170]: /var/log/nvlsm.log log file opened
Nov 12 10:42:35 gpustack-worker-03 OpenSM[7170]: OpenSM 2025.06.10_7194d2f_977e594_ae214d2
Nov 12 10:42:35 gpustack-worker-03 OpenSM[7170]: Entering DISCOVERING state
Nov 12 10:42:36 gpustack-worker-03 OpenSM[7170]: Entering MASTER state
Nov 12 10:42:40 gpustack-worker-03 nv-fabricmanager[7196]: NodeId 0 partition id 57082 is activated.
Nov 12 10:42:40 gpustack-worker-03 nv-fabricmanager[7196]: Successfully configured all the available GPUs and NVSwitches to route NVLink traffic. NVLink Peer-to-Peer support will be enabled once the GPUs are successfully registered with the NVLink fabric.
Nov 12 10:42:40 gpustack-worker-03 nvidia-fabricmanager-start[6750]: Started "Nvidia Fabric Manager"
Nov 12 10:42:40 gpustack-worker-03 systemd[1]: Started Start NVIDIA NVLink Management.
░░ Subject: A start job for unit nvidia-fabricmanager.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit nvidia-fabricmanager.service has finished successfully.
░░ 
░░ The job identifier is 306.
Nov 12 10:50:22 gpustack-worker-03 systemd[1]: /etc/systemd/system/nvidia-fabricmanager.service:15: PIDFile= references a path below legacy directory /var/run/, updating /var/run/nvidia-fabricmanager/nv-fabricmanager.pid → /run/nvidia-fabricmanager/nv-fabricmanager.pid; please update the unit file accordingly.
```
NixOS module config I'm using:
```nix
  boot = {
    kernelParams = [
      "nokaslr"
      "iomem=relaxed"
      "pcie_aspm=off"
    ];

    extraModprobeConfig = ''
      options nvidia NVreg_DynamicPowerManagement=0
    '';
  };

  hardware = {
    enableRedistributableFirmware = true;
    firmware = [ config.hardware.nvidia.package.firmware ];
    cpu.amd.updateMicrocode = true;

    nvidia-container-toolkit = {
      enable = true;
      mount-nvidia-executables = true;
      device-name-strategy = "uuid";
    };

    graphics = {
      enable = true;
      enable32Bit = true;
    };

    nvidia = {
      open = true;
      package = config.boot.kernelPackages.nvidiaPackages.dc_590;
      gsp.enable = true;
      datacenter = {
        enable = true;
        settings = {
        };
        nvswitch = {
          enable = nodenum == 3;
          cudaPackages = pkgs.cudaPackages_13_1;
        };
      };
      nvidiaPersistenced = true;
      powerManagement.enable = false;
    };
  };
```
I would be super happy if we could merge this soonish, so that this can be part of NixOS-26.11 :heart: @ConnorBaker
