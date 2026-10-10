From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opensubdiv: cleanup, fix build on CUDA 13
Date: Sat, 10 Oct 2026 00:07:23 +0000
Message-ID: <571724.c6091408374@nixpkgs.nixlore.dev>
In-Reply-To: <571724@nixpkgs.nixlore.dev>
References: <571724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571724#issuecomment-6091408374
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR broke `vtk_9_5`:
> 
> ```
> $ nix build nixpkgs/739535235cb8051cab87827f8bf9aa4e6d7d78ce#vtk
> $ nix build nixpkgs/a1a2b117f5a73b815b89578114cf35ec2fcb16b2#vtk
> error: Cannot build '/nix/store/wg816p1120hm0f8w7gj4jyi9xsghgigl-vtk-9.5.2.drv'.
>        Reason: builder failed with exit code 1.
>        Output paths:
>          /nix/store/nw2dkhbh3jsvry6kdr31zf4l5vvfpcjn-vtk-9.5.2
>        Last 25 log lines:
>          ...
>        > -- Looking for SO_REUSEADDR
>        > -- Looking for SO_REUSEADDR - found
>        > -- Could NOT find PEGTL (missing: PEGTL_INCLUDE_DIR) (Required is at least version "2.0.0")
>        > CMake Error at CMake/vtkModule.cmake:5357 (message):
>        >   Could not find the PEGTL external dependency.
>        > Call Stack (most recent call first):
>        >   CMake/vtkModule.cmake:5994 (vtk_module_find_package)
>        >   CMake/vtkModule.cmake:5861 (vtk_module_third_party_external)
>        >   ThirdParty/pegtl/CMakeLists.txt:1 (vtk_module_third_party)
>        >
>        > 
>        > -- Configuring incomplete, errors occurred!
>        For full logs, run:
>          nix log /nix/store/wg816p1120hm0f8w7gj4jyi9xsghgigl-vtk-9.5.2.drv
> ```

Good spot, I'll have a PR up shortly to fix it. Looks like one of the interim changes in this PR forgot to flip a condition after changing it's corresponding pair.

EDIT: Tagged you as a reviewer on #572295.
