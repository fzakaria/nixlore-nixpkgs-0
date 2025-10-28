From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Tue, 28 Oct 2025 14:43:39 +0000
Message-ID: <448456.c3456860077@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3456860077
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great work, and perhaps good to know it is not solely a NixOS issue. [Searching for “mesa” on the BMD Forums](https://forum.blackmagicdesign.com/search.php?keywords=mesa) does show several posts with the same issue as well. The only one with some sort of resolution is [moving from opencl-mesa to opencl-amd](https://forum.blackmagicdesign.com/viewtopic.php?f=21&t=227278&p=1175298) (presumably they are using Arch).

This made me wonder then, @LunNova, if the “problem” that your PR causes for me is rooted in a change to ordering, causing AMD to get loaded before Nvidia. However `diffoscope --diff-mask '/nix/store/.{32}'` with my opengl-drivers dir results in a rather small diff:

opengl-drivers diff
```diff
--- opengl-unpatched
+++ opengl-patched
├── stat {}
│ @@ -1,7 +1,7 @@
│  
│    Size: 60        	Blocks: 2          IO Block: 131072 symbolic link
│  Device: 0,34	Access: (0777/lrwxrwxrwx)  Uid: ( 1000/user)   Gid: (  100/   users)
│  
│ -Modify: 2025-10-28 14:23:40.940908981 +0000
│ +Modify: 2025-10-28 14:23:54.044902265 +0000
│   --- opengl-unpatched/bin
├── +++ opengl-patched/bin
│ ├── file list
│ │ @@ -1,21 +1,27 @@
│ │  .hipcc-wrapped
│ │  .hipcc.pl-wrapped
│ │  .hipconfig-wrapped
│ │  .hipconfig.pl-wrapped
│ │  amdclang
│ │  amdclang++
│ │ +clang
│ │ +clang++
│ │ +clang-offload-bundler
│ │  clinfo
│ │  hipcc
│ │  hipcc.pl
│ │  hipcc_cmake_linker_helper
│ │  hipconfig
│ │  hipconfig.pl
│ │  hipdemangleatp
│ │  hipvars.pm
│ │ +ld.lld
│ │ +lld
│ │ +llvm-objcopy
│ │  mesa-overlay-control.py
│ │  mesa-screenshot-control.py
│ │  nvidia-sleep.sh
│ │  roc-obj
│ │  roc-obj-extract
│ │  roc-obj-extract.bat
│ │  roc-obj-ls
```
