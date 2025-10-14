From: "Kitt3120" <Kitt3120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Tue, 14 Oct 2025 01:08:38 +0000
Message-ID: <448456.c3399588881@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3399588881
X-GitHub-Login: Kitt3120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so

- I am building on nixos-unstable again, which is currently at cf3f5c4def3c7b5f1fc012b3d839575dbe552d43. (Edit: Now at https://github.com/NixOS/nixpkgs/commit/5e2a59a5b1a82f89f2c7e598302a9cacebb72a67, still broken)
- I removed my `hardware.graphics.extraPackages` definition, resulting in hipblas and rocblas being dropped. The option only evaluates to `clr-6.4.3` now, as this is added by enabling `hardware.amdgpu.opencl.enable`.
- I removed the mentioned fix that uses systemd tmpfiles, as I can't build hipblas locally, as long as LunNova's patch has not merged yet. Shouldn't have anything to do with this right now anyway.
- I am using DaVinci Resolve Studio 20.2.1 Build 6 from current nixos-unstable.

Symptoms:
- I can create new projects
- When in a newly created project, previews of imported media does not render
- When in a newly created project, playback does not work
- When trying to open an existing project, DaVinci freezes at 28% loading
- Starting up the dashboard and quitting, or creating a new project, then quitting, results in the following processes still running:
  - resolve
  - bwrap
  - bash
- DaVinci can start again without those processes being killed, resulting in having multiple of those processes stuck until killed

strace -f:
- LOTS of lines from msync, read, and futex (a startup + trying to load project is about 200 MiB of text)
```[pid 112316] msync(0x7f62f8bf7000, 4096, MS_SYNC <unfinished ...>
[pid 112275] msync(0x7fa239c7d000, 4096, MS_SYNC <unfinished ...>
[pid 111702] <... futex resumed>)       = -1 ETIMEDOUT (Connection timed out)
[pid 112357] msync(0x7fd2a6009000, 4096, MS_SYNC <unfinished ...>
[pid 112191] read(131 <unfinished ...>
[pid 112316] msync(0x7f62f8bf8000, 4096, MS_SYNC <unfinished ...>
[pid 112275] msync(0x7fa239c7e000, 4096, MS_SYNC <unfinished ...>
[pid 111702] futex(0x7fb03c41e208, FUTEX_WAKE_PRIVATE, 1 <unfinished ...>
[pid 112357] msync(0x7fd2a600a000, 4096, MS_SYNC <unfinished ...>
[pid 112191] <... read resumed>, 0x7faf2f6d0360, 8) = -1 EAGAIN (Resource temporarily unavailable)
```
- also something about glibc and fonts:
```
[pid 112357] msync(0x7fd2a6114000, 4096, MS_SYNC <unfinished ...>
[pid 112316] msync(0x7f62f8c94000, 4096, MS_SYNC <unfinished ...>
[pid 111597] openat(AT_FDCWD, "/nix/store/qhw0sp183mqd04x5jp75981kwya64npv-glibc-2.40-66/lib/locale/UTF-8/LC_CTYPE", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 112275] msync(0x7fa239d13000, 4096, MS_SYNC <unfinished ...>
[pid 111597] <... openat resumed>)      = -1 ENOENT (No such file or directory)
 ([{fd=106, revents=POLLIN}])
```
Logs:
- [ResolveDebug.txt](https://gist.github.com/Kitt3120/46d91ebb86afb22ebf1de64ce674cbbf), mentioning BlackmagicRawAPI and OpenCL failing to load:
```
0x7f78e958a000 | Main                 | INFO  | 2025-10-14 02:53:20,995 | Show splash screen message: Loading Project Libraries
0x7f76bb1fa000 | GPU.MultiBoardMgr    | INFO  | 2025-10-14 02:53:20,996 | Let There Be OpenCL Light!
0x7f76bb1fa000 | GPU.MultiBoardMgr    | INFO  | 2025-10-14 02:53:20,996 | Initializing OpenCL board manager for Main Display GPU gpu:96b9a92e.77936506.
0x7f76b99f7000 | UI.GLContext         | INFO  | 2025-10-14 02:53:20,996 | Creating shared OpenGL context for this thread (2 total).
0x7f78e958a000 | Main                 | INFO  | 2025-10-14 02:53:20,997 | Show splash screen message: Initializing system components
0x7f78e958a000 | Main                 | INFO  | 2025-10-14 02:53:20,998 | Show splash screen message: Loading video codecs
0x7f78e958a000 | Main                 | INFO  | 2025-10-14 02:53:20,999 | Show splash screen message: Loading video plugins
/nix/store/6pd7np83w3c36vd7ndn5sj057bzm5h0n-davinci-resolve-studio-20.2.1/bin/BlackmagicRawAPI/libBlackmagicRawAPI.so: cannot open shared object file: No such file or directory
/nix/store/6pd7np83w3c36vd7ndn5sj057bzm5h0n-davinci-resolve-studio-20.2.1/bin/libBlackmagicRawAPI.so: cannot open shared object file: No such file or directory
0x7f78e958a000 | Main                 | INFO  | 2025-10-14 02:53:20,999 | Show splash screen message: Loading Fairlight Engine
0x7f76b99f7000 | DVIP                 | ERROR | 2025-10-14 02:53:21,002 | Failed to create OpenCL context:

DVIP Exception: OpenCL error
 - API: OpenCL
 - API Error Code: Unknown CL error. (-1000)
 - Call stack:
   1   resolve                                 0x9bbdfc2 
   2   resolve                                 0x9c5dcc6 
   3   resolve                                 0x9c5d2c0 
   4   resolve                                 0x9c5c15e 
   5   resolve                                 0x9c3c119 
   6   resolve                                 0x9c400cc 
   7   resolve                                 0x7a4e16e 
   8   resolve                                 0x7a5090b 
   9   resolve                                 0x7a50e6a 
   10  resolve                                 0x7a5718f 
   11  libc.so.6                          0x7f78dc29a97a 
   12  libc.so.6                          0x7f78dc322d2c 

0x7f76b99f7000 | GPU.SingleBoardMgr   | ERROR | 2025-10-14 02:53:21,002 | Failed to initialize OpenCL board manager for "AMD Radeon RX 7900 XTX" (gpu:96b9a92e.77936506): Failed to initialize OpenCL context
0x7f76bb1fa000 | GPU.SingleBoardMgr   | ERROR | 2025-10-14 02:53:21,002 | Failed to initialize SingleBoardManager.
0x7f76bb1fa000 | GPU.MultiBoardMgr    | ERROR | 2025-10-14 02:53:21,002 | Failed to initialize board manager for gpu:96b9a92e.77936506.
0x7f77479ea000 | IO                   | INFO  | 2025-10-14 02:53:21,003 | IO codec initialization completed in 5 ms.
```
What I tried:
- Deactivating license and removing ~/.local/share/DaVinciResolve/
- Adding 8873d34b3bbafde6f42f1068060604968ff05d92 (commit before rocmPackages: 6.3.3 -> 6.4.2) as a flake input and using that clr in `hardware.graphics.extraPackages`. So basically downgrading clr to 6.3.3.
- Selecting only 1 GPU in DaVinci preferences instead of "auto"
- Starting with `ROCR_VISIBLE_DEVICES=0` to expose only my main GPU
- Rebooting

I can't get it to work.
