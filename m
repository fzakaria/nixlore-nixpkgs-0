From: "Kitt3120" <Kitt3120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Wed, 03 Dec 2025 21:01:10 +0000
Message-ID: <448456.c3608823192@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3608823192
X-GitHub-Login: Kitt3120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Kitt3120 does your package declaration still work for you?
> I tried it, but now davinci resolve does not even show the project manager, but actually instantly crashes.
>
> I use rusticl instead of rocm though with my AMD Radion 780M integrated GPU. And it worked previously. I am on Nixpkgs 25.11, the new stable.
>
> Another thing I am thinking is: resolve previously did not start when setting `QT_QPA_PLATFORM="wayland"`, but only when `QT_QPA_PLATFORM="xcb"`. But now, with Gnome 49 dropping X11 support, I removed the line `services.xserver.enable = true;`.
>
> Anyway, my debug logs look like this and if anyone has a clue, I am happy to hear that and test different configurations.
>
>
> ```
> 0x7f1a4a433000 | Main                 | INFO  | 2025-12-03 12:23:55,388 | Running DaVinci Resolve v20.2.3.0006 (Linux/Clang x86_64)
> 0x7f1a4a433000 | Main                 | INFO  | 2025-12-03 12:23:55,388 | BMD_BUILD_UUID ca8d1c2f-1e97-42bf-8e6e-7d100b281fa9
> 0x7f1a4a433000 | Main                 | INFO  | 2025-12-03 12:23:55,388 | BMD_GIT_COMMIT 14afe2c9cac879ba880bb57b3d6987912c4679c4
> 0x7f1a4a433000 | GPUDetect            | INFO  | 2025-12-03 12:23:55,389 | Starting GPUDetect 1.2_9-a4
> 0x7f1a4a433000 | GPUDetect            | WARN  | 2025-12-03 12:23:55,684 | X11 logs not found.
> 0x7f1a4a433000 | GPUDetect            | ERROR | 2025-12-03 12:23:55,684 | No Main Display GPU found and no monitors found to match, defaulting to gpu:d5f47eca.7b092bf5.
> 0x7f1a4a433000 | GPUDetect            | INFO  | 2025-12-03 12:23:55,684 | Done in 294 ms.
> 0x7f1a4a433000 | GPUDetect            | INFO  | 2025-12-03 12:23:55,684 | Detected System:
> 0x7f1a4a433000 | GPUDetect            | INFO  | 2025-12-03 12:23:55,684 |   - OS: Linux NixOS 25.11 (Xantusia)
> 0x7f1a4a433000 | GPUDetect            | INFO  | 2025-12-03 12:23:55,684 |   - Model: HP 8B6E
> 0x7f1a4a433000 | GPUDetect            | INFO  | 2025-12-03 12:23:55,684 |   - System ID: f30d74503cb949e2aaca7fe0dfd9e223
> 0x7f1a4a433000 | GPUDetect            | INFO  | 2025-12-03 12:23:55,684 |   - CPU: AMD Ryzen 7 7840U w/ Radeon 780M Graphics, 16 threads, x86-64
> 0x7f1a4a433000 | GPUDetect            | INFO  | 2025-12-03 12:23:55,684 |   - RAM: 15.3 GiB used of 30.6 GiB
> 0x7f1a4a433000 | GPUDetect            | INFO  | 2025-12-03 12:23:55,684 | Detected 1 GPUs:
> 0x7f1a4a433000 | GPUDetect            | INFO  | 2025-12-03 12:23:55,684 |   - "AMD Radeon 780M Graphics (radeonsi, phoenix, LLVM 21.1.2, DRM 3.64, 6.17.9)" (gpu:d5f47eca.7b092bf5) <- Main Display GPU
> 0x7f1a4a433000 | GPUDetect            | INFO  | 2025-12-03 12:23:55,684 |     Discrete, 512 MiB VRAM
> 0x7f1a4a433000 | GPUDetect            | INFO  | 2025-12-03 12:23:55,685 |     Matches: OpenCL
> 0x7f1a4a433000 | GPUDetect            | INFO  | 2025-12-03 12:23:55,685 | Detected 1 monitors:
> 0x7f1a4a433000 | Main.GPUConfig       | INFO  | 2025-12-03 12:23:55,685 | Compute API set to automatic, defaulting to OpenCL.
> 0x7f1a4a433000 | Main.GPUConfig       | INFO  | 2025-12-03 12:23:55,685 | Selected compute API: OpenCL
> 0x7f1a4a433000 | Main.GPUConfig       | INFO  | 2025-12-03 12:23:55,685 | Automatic GPU Selection:
> 0x7f1a4a433000 | Main.GPUConfig       | INFO  | 2025-12-03 12:23:55,685 |   - "AMD Radeon 780M Graphics (radeonsi, phoenix, LLVM 21.1.2, DRM 3.64, 6.17.9)" (gpu:d5f47eca.7b092bf5)
> 0x7f1a4a433000 | IO                   | INFO  | 2025-12-03 12:23:55,685 | RED InitializeSdk with library path at /nix/store/8rczwcg2y1pizxbpscqc9lpwp9w3rv11-davinci-resolve-20.2.3/libs
> 0x7f1a4a433000 | IO                   | INFO  | 2025-12-03 12:23:55,749 | R3DAPI 9.1.1-57f6471 (20251008 Lx64S OpenCL-Fix) R3DSDK 9.1.1-57f6471 (20251008 Lx64D C3B3 OpenCL-Fix) RED OPENCL 9.1.2-0 (20251008) [/nix/store/8rczwcg2y1pizxbpscqc9lpwp9w3rv11-davinci-resolve-20.2.3/libs/] init is successful
> libDeckLinkAPI.so: cannot open shared object file: No such file or directory
> 0x7f1a4a433000 | Main                 | INFO  | 2025-12-03 12:23:55,749 | Decklink model name: '', version: ''
> 0x7f1a4a433000 | DVIP                 | INFO  | 2025-12-03 12:23:55,749 | DVIP release/20.2.3 build 5 (2911bb7349f9231d95027cde33a677d4ef47b576). Release, version 20.2.3.
> 0x7f19cf3ef000 | IO                   | INFO  | 2025-12-03 12:23:55,993 | Using DNxHR library v3.0.0.1312r
> Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
> 0x7f19d03f0000 | Fusion               | INFO  | 2025-12-03 12:23:56,258 | Fusion Build: 45bdfb5a_0006 (Nov  3 2025 07:13:21)
> 0x7f19b31f2000 | Fusion               | INFO  | 2025-12-03 12:23:56,263 | fusionsystem: = "/nix/store/8rczwcg2y1pizxbpscqc9lpwp9w3rv11-davinci-resolve-20.2.3/libs/Fusion/libfusionsystem.so"
> 0x7f19b31f2000 | Fusion               | INFO  | 2025-12-03 12:23:56,267 | FusionLibs: = "/nix/store/8rczwcg2y1pizxbpscqc9lpwp9w3rv11-davinci-resolve-20.2.3/libs/Fusion/"
> 0x7f19b31f2000 | Fusion               | INFO  | 2025-12-03 12:23:56,267 | UserData:   = "/home/axo/.local/share/DaVinciResolve/Fusion"
> 0x7f19b31f2000 | Fusion               | INFO  | 2025-12-03 12:23:56,267 | Profiles:   = "UserData:Profiles/"
> 0x7f19cf3ef000 | IO                   | INFO  | 2025-12-03 12:23:56,268 | Initialized ARRIImageSDK version 9.0.0
> 0x7f19cf3ef000 | IO                   | INFO  | 2025-12-03 12:23:56,288 | Apple ProRes RAW plugin - Standard v1.3 [com.apple.proresraw.prrplugin.standardrawconversion]
> 0x7f19cf3ef000 | IO                   | INFO  | 2025-12-03 12:23:56,288 | Found 1 Apple ProRes RAW plugins.
> 0x7f19cf3ef000 | IO                   | ERROR | 2025-12-03 12:23:56,288 | ProRes RAW SDK raw conversion plug-in loading error(s): unable to open default plug-in directory /usr/local/lib/proresraw/plugins
> 0x7f19cf3ef000 | IO                   | INFO  | 2025-12-03 12:23:56,288 | IO codec library load completed in 295 ms.
> 0x7f1a4a433000 | SyManager            | WARN  | 2025-12-03 12:23:56,316 | Failed to load user preferences.
> 0x7f1a4a433000 | UI                   | INFO  | 2025-12-03 12:23:56,322 | UI language is set to "Auto", and system language is "en".
> Attribute Qt::AA_ShareOpenGLContexts must be set before QCoreApplication is created.
> 0x7f19a17fc000 | DbCommon2            | INFO  | 2025-12-03 12:23:56,327 | Creating default dblist file: /home/axo/.local/share/DaVinciResolve/configs/.dblist
> 0x7f19a17fc000 | DbCommon2            | INFO  | 2025-12-03 12:23:56,327 | Loading dblist file: /home/axo/.local/share/DaVinciResolve/configs/.dblist
> 0x7f1a4a433000 | Main                 | INFO  | 2025-12-03 12:23:56,416 | Finished loading Application style sheet
> 0x7f1a4a433000 | Main                 | INFO  | 2025-12-03 12:23:56,459 | Show splash screen
> 0x7f1a4a433000 | Main                 | INFO  | 2025-12-03 12:23:56,459 | Show splash screen message: Starting Up
> 
> 
> ==========[CRASH DUMP]==========
> #TIME Wed Dec  3 12:23:56 2025 - Uptime 00:00:00 (hh:mm:ss)
> #PROGRAM_NAME DaVinci Resolve v20.2.3.0006 (Linux/Clang x86_64)
> #BMD_ARCHITECTURE x86_64
> #BMD_BUILD_UUID ca8d1c2f-1e97-42bf-8e6e-7d100b281fa9
> #BMD_GIT_COMMIT 14afe2c9cac879ba880bb57b3d6987912c4679c4
> #BMD_UTIL_VERSION 20.2.3.0006
> #OS Linux
> 
> /nix/store/8rczwcg2y1pizxbpscqc9lpwp9w3rv11-davinci-resolve-20.2.3/bin/resolve() [0x5eefe59]
> /nix/store/8rczwcg2y1pizxbpscqc9lpwp9w3rv11-davinci-resolve-20.2.3/bin/resolve() [0x5eef022]
> /usr/lib/libc.so.6(+0x419c0) [0x7f1a3ce419c0]
> /nix/store/swch85kls1srlrji1i0g28wpa4y607hk-llvm-21.1.2-lib/lib/libLLVM.so.21.1(_ZNK4llvm18MachinePointerInfo12getAddrSpaceEv+0) [0x7f19f3995e60]
> /nix/store/swch85kls1srlrji1i0g28wpa4y607hk-llvm-21.1.2-lib/lib/libLLVM.so.21.1(+0x1a608f5) [0x7f19f40608f5]
> /nix/store/swch85kls1srlrji1i0g28wpa4y607hk-llvm-21.1.2-lib/lib/libLLVM.so.21.1(+0x1a61455) [0x7f19f4061455]
> /nix/store/7mhwyrv7rpvd5172hanh47lzihmg2yfc-llvm-19.1.7-lib/lib/libLLVM.so.19.1(_ZN4llvm14FoldingSetBase19FindNodeOrInsertPosERKNS_16FoldingSetNodeIDERPvRKNS0_14FoldingSetInfoE+0xc8) [0x7f19811072a8]
> /nix/store/7mhwyrv7rpvd5172hanh47lzihmg2yfc-llvm-19.1.7-lib/lib/libLLVM.so.19.1(_ZN4llvm12SelectionDAG11getRegisterEjNS_3EVTE+0xce) [0x7f1981e6063e]
> /nix/store/7mhwyrv7rpvd5172hanh47lzihmg2yfc-llvm-19.1.7-lib/lib/libLLVM.so.19.1(+0x4425415) [0x7f1984625415]
> /nix/store/7mhwyrv7rpvd5172hanh47lzihmg2yfc-llvm-19.1.7-lib/lib/libLLVM.so.19.1(_ZN4llvm16SelectionDAGISel14LowerArgumentsERKNS_8FunctionE+0xc40) [0x7f1981de8140]
> /nix/store/7mhwyrv7rpvd5172hanh47lzihmg2yfc-llvm-19.1.7-lib/lib/libLLVM.so.19.1(_ZN4llvm16SelectionDAGISel20SelectAllBasicBlocksERKNS_8FunctionE+0x2cf1) [0x7f1981eb0831]
> /nix/store/7mhwyrv7rpvd5172hanh47lzihmg2yfc-llvm-19.1.7-lib/lib/libLLVM.so.19.1(_ZN4llvm16SelectionDAGISel20runOnMachineFunctionERNS_15MachineFunctionE+0xcc) [0x7f1981eb160c]
> /nix/store/7mhwyrv7rpvd5172hanh47lzihmg2yfc-llvm-19.1.7-lib/lib/libLLVM.so.19.1(_ZN4llvm22SelectionDAGISelLegacy20runOnMachineFunctionERNS_15MachineFunctionE+0x19a) [0x7f1981e9f3aa]
> /nix/store/7mhwyrv7rpvd5172hanh47lzihmg2yfc-llvm-19.1.7-lib/lib/libLLVM.so.19.1(+0x15a1c68) [0x7f19817a1c68]
> /nix/store/7mhwyrv7rpvd5172hanh47lzihmg2yfc-llvm-19.1.7-lib/lib/libLLVM.so.19.1(_ZN4llvm13FPPassManager13runOnFunctionERNS_8FunctionE+0x4d3) [0x7f19813cd503]
> /nix/store/7mhwyrv7rpvd5172hanh47lzihmg2yfc-llvm-19.1.7-lib/lib/libLLVM.so.19.1(+0x2f0032b) [0x7f198310032b]
> /nix/store/7mhwyrv7rpvd5172hanh47lzihmg2yfc-llvm-19.1.7-lib/lib/libLLVM.so.19.1(_ZN4llvm6legacy15PassManagerImpl3runERNS_6ModuleE+0x489) [0x7f19813cf4a9]
> /nix/store/lip6dv6gff89p3jgpwwyzwn20ki72zlj-mesa-25.1.7/lib/libgallium-25.1.7.so(+0xbab9d4) [0x7f198a3ab9d4]
> /nix/store/lip6dv6gff89p3jgpwwyzwn20ki72zlj-mesa-25.1.7/lib/libgallium-25.1.7.so(+0xace041) [0x7f198a2ce041]
> /nix/store/lip6dv6gff89p3jgpwwyzwn20ki72zlj-mesa-25.1.7/lib/libgallium-25.1.7.so(+0xacfc28) [0x7f198a2cfc28]
> /nix/store/lip6dv6gff89p3jgpwwyzwn20ki72zlj-mesa-25.1.7/lib/libgallium-25.1.7.so(+0xa5564b) [0x7f198a25564b]
> /nix/store/lip6dv6gff89p3jgpwwyzwn20ki72zlj-mesa-25.1.7/lib/libgallium-25.1.7.so(+0xa58a21) [0x7f198a258a21]
> /nix/store/lip6dv6gff89p3jgpwwyzwn20ki72zlj-mesa-25.1.7/lib/libgallium-25.1.7.so(+0xae4457) [0x7f198a2e4457]
> /nix/store/lip6dv6gff89p3jgpwwyzwn20ki72zlj-mesa-25.1.7/lib/libgallium-25.1.7.so(+0x5db4a1) [0x7f1989ddb4a1]
> /nix/store/lip6dv6gff89p3jgpwwyzwn20ki72zlj-mesa-25.1.7/lib/libgallium-25.1.7.so(+0x612d78) [0x7f1989e12d78]
> /usr/lib/libc.so.6(+0x9a97a) [0x7f1a3ce9a97a]
> /usr/lib/libc.so.6(+0x122d2c) [0x7f1a3cf22d2c]
> Signal Number = 11
> 
> ================================
> 0x7f197e1fd000 | Main                 | INFO  | 2025-12-03 12:23:56,877 | Local SysId:A0D365BE32E1 Hostname:chalco Timezone: UTC+0000
> 0x7f197e1fd000 | CrashReport          | ERROR | 2025-12-03 12:23:57,010 | Compress() : Failed to add file:/home/axo/.local/share/DaVinciResolve/configs/UI.preset to archive.
> ActCCMessage Already in Table: Code= c005, Mode= 13, Level=  1, CmdKey= -1, Option= 0
> ActCCMessage Already in Table: Code= c006, Mode= 13, Level=  1, CmdKey= -1, Option= 0
> ActCCMessage Already in Table: Code= c007, Mode= 13, Level=  1, CmdKey= -1, Option= 0
> ActCCMessage Already in Table: Code= 2282, Mode=  0, Level=  0, CmdKey= 8, Option= 0
> log4cxx: No appender could be found for logger (UI).
> log4cxx: Please initialize the log4cxx system properly.
> ```
>

Hey, sad to hear that it doesn't work for you. Can't check it at the moment, but it was working fine yesterday.

My guess is that because you're using rusticl, and it worked before, there may be another regression in an even earlier commit.

What you can do to find out is the same thing I did. Clone nixpkgs and configure your flake file (or your channel, if you do not use flakes) to point to that. So your config builds from the local nixpkgs version. Then go to the branch you want to test, e.g. master, and run git bisect with a last known good commit and a bad commit. Between each bisect iteration, rebuild your config, and try to run davinci again. Mark the commit as good or bad based on if davinci works or not. If there is any regression, you will find it sooner or later.

Let me warn you about compile times though. If you're reaching older mesa versions which are not cached anymore, nix is going to build them locally. If I remember correctly, a mesa build took somewhere between 15 and 30 minutes on my Ryzen 9 9950X.
