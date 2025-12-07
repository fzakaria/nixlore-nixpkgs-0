From: "json1c" <json1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: amdgpu regression causing freezes, fix available upstream
Date: Sun, 07 Dec 2025 13:00:12 +0000
Message-ID: <466945.c3622001084@nixpkgs.nixlore.dev>
In-Reply-To: <466945@nixpkgs.nixlore.dev>
References: <466945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466945#issuecomment-3622001084
X-GitHub-Login: json1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m also experiencing this regression after rebuilding my system to nixpkgs-25.11

```дек 06 13:18:39 legion kernel: amdgpu 0000:06:00.0: amdgpu: Dumping IP State
дек 06 13:18:39 legion kernel: amdgpu 0000:06:00.0: amdgpu: Dumping IP State Completed
дек 06 13:18:39 legion kernel: amdgpu 0000:06:00.0: amdgpu: [drm] AMDGPU device coredump file has been created
дек 06 13:18:39 legion kernel: amdgpu 0000:06:00.0: amdgpu: [drm] Check your /sys/class/drm/card2/device/devcoredump/data
дек 06 13:18:39 legion kernel: amdgpu 0000:06:00.0: amdgpu: ring gfx_0.1.0 timeout, signaled seq=14894, emitted seq=14896
дек 06 13:18:39 legion kernel: amdgpu 0000:06:00.0: amdgpu:  Process .kwin_wayland-w pid 2517 thread kwin_wayla:cs0 pid 2555
дек 06 13:18:39 legion kernel: amdgpu 0000:06:00.0: amdgpu: Starting gfx_0.1.0 ring reset
дек 06 13:18:39 legion kernel: amdgpu 0000:06:00.0: amdgpu: Ring gfx_0.1.0 reset failed
дек 06 13:18:39 legion kernel: amdgpu 0000:06:00.0: amdgpu: GPU reset begin!
дек 06 13:18:39 legion kernel: amdgpu 0000:06:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
дек 06 13:18:40 legion kernel: amdgpu 0000:06:00.0: amdgpu: MODE2 reset
дек 06 13:18:40 legion kernel: amdgpu 0000:06:00.0: amdgpu: GPU reset succeeded, trying to resume
дек 06 13:18:40 legion kernel: [drm] PCIE GART of 1024M enabled (table at 0x000000F41FC00000).
дек 06 13:18:40 legion kernel: amdgpu 0000:06:00.0: amdgpu: PSP is resuming...
дек 06 13:18:40 legion kernel: amdgpu 0000:06:00.0: amdgpu: reserve 0xa00000 from 0xf41e000000 for PSP TMR
дек 06 13:18:40 legion kernel: amdgpu 0000:06:00.0: amdgpu: RAS: optional ras ta ucode is not available
дек 06 13:18:40 legion kernel: amdgpu 0000:06:00.0: amdgpu: RAP: optional rap ta ucode is not available
дек 06 13:18:40 legion kernel: amdgpu 0000:06:00.0: amdgpu: SECUREDISPLAY: optional securedisplay ta ucode is not available
дек 06 13:18:40 legion kernel: amdgpu 0000:06:00.0: amdgpu: SMU is resuming...
дек 06 13:18:40 legion kernel: amdgpu 0000:06:00.0: amdgpu: SMU is resumed successfully!
дек 06 13:18:40 legion kernel: amdgpu 0000:06:00.0: amdgpu: kiq ring mec 2 pipe 1 q 0
дек 06 13:18:40 legion kernel: amdgpu 0000:06:00.0: amdgpu: [drm] DMUB hardware initialized: version=0x05002C00
дек 06 13:18:40 legion kernel: amdgpu 0000:06:00.0: amdgpu: ring gfx_0.0.0 uses VM inv eng 0 on hub 0
дек 06 13:18:40 legion kernel: amdgpu 0000:06:00.0: amdgpu: ring gfx_0.1.0 uses VM inv eng 1 on hub 0
дек 06 13:18:40 legion kernel: amdgpu 0000:06:00.0: amdgpu: ring comp_1.0.0 uses VM inv eng 4 on hub 0
дек 06 13:18:40 legion kernel: amdgpu 0000:06:00.0: amdgpu: ring comp_1.1.0 uses VM inv eng 5 on hub 0
дек 06 13:18:40 legion kernel: amdgpu 0000:06:00.0: amdgpu: ring comp_1.2.0 uses VM inv eng 6 on hub 0
дек 06 13:18:40 legion kernel: amdgpu 0000:06:00.0: amdgpu: ring comp_1.3.0 uses VM inv eng 7 on hub 0
дек 06 13:18:40 legion kernel: amdgpu 0000:06:00.0: amdgpu: ring comp_1.0.1 uses VM inv eng 8 on hub 0
дек 06 13:18:40 legion kernel: amdgpu 0000:06:00.0: amdgpu: ring comp_1.1.1 uses VM inv eng 9 on hub 0
дек 06 13:18:40 legion kernel: amdgpu 0000:06:00.0: amdgpu: ring comp_1.2.1 uses VM inv eng 10 on hub 0
дек 06 13:18:40 legion kernel: amdgpu 0000:06:00.0: amdgpu: ring comp_1.3.1 uses VM inv eng 11 on hub 0
дек 06 13:18:40 legion kernel: amdgpu 0000:06:00.0: amdgpu: ring kiq_0.2.1.0 uses VM inv eng 12 on hub 0
дек 06 13:18:40 legion kernel: amdgpu 0000:06:00.0: amdgpu: ring sdma0 uses VM inv eng 13 on hub 0
дек 06 13:18:40 legion kernel: amdgpu 0000:06:00.0: amdgpu: ring vcn_dec_0 uses VM inv eng 0 on hub 8
дек 06 13:18:40 legion kernel: amdgpu 0000:06:00.0: amdgpu: ring vcn_enc_0.0 uses VM inv eng 1 on hub 8
дек 06 13:18:40 legion kernel: amdgpu 0000:06:00.0: amdgpu: ring vcn_enc_0.1 uses VM inv eng 4 on hub 8
дек 06 13:18:40 legion kernel: amdgpu 0000:06:00.0: amdgpu: ring jpeg_dec uses VM inv eng 5 on hub 8

дек 06 13:18:40 legion kernel: [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Failed to initialize parser -125!
дек 06 13:18:40 legion kwin_wayland[2517]: 0x2: GL_CONTEXT_LOST in context lost
дек 06 13:18:40 legion kwin_wayland[2517]: 0x2: GL_CONTEXT_LOST in context lost
дек 06 13:18:40 legion kwin_wayland[2517]: 0x2: GL_CONTEXT_LOST in context lost
дек 06 13:18:40 legion kwin_wayland[2517]: 0x2: GL_CONTEXT_LOST in context lost
дек 06 13:18:40 legion kwin_wayland[2517]: 0x2: GL_CONTEXT_LOST in context lost
дек 06 13:18:40 legion kwin_wayland[2517]: 0x2: GL_CONTEXT_LOST in context lost
дек 06 13:18:40 legion kwin_wayland[2517]: 0x2: GL_CONTEXT_LOST in context lost
дек 06 13:18:40 legion kwin_wayland[2517]: Rendering a layer failed!
дек 06 13:18:40 legion kwin_wayland[2517]: Failed to find a working output layer configuration! Enabled layers:
дек 06 13:18:40 legion kwin_wayland[2517]: src QRectF(0,0 2560x1600) -> dst QRect(0,0 2560x1600)
дек 06 13:18:40 legion kwin_wayland[2517]: src QRectF(0,0 256x256) -> dst QRect(2552,-2 256x256)
дек 06 13:18:40 legion kwin_wayland[2517]: 0x2: GL_CONTEXT_LOST in context lost
