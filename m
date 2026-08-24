From: "laczek14" <laczek14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] koboldcpp: refactor, 1.119 -> 1.124
Date: Mon, 24 Aug 2026 07:57:57 +0000
Message-ID: <537338.c5392299303@nixpkgs.nixlore.dev>
In-Reply-To: <537338@nixpkgs.nixlore.dev>
References: <537338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537338#issuecomment-5392299303
X-GitHub-Login: laczek14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i tried the release26.05 koboldcpp package aka. building it into my NixOS system and it seems to not work?
does your build checks fix it?(gemma-4-32B some RP finetune is what i tried to launch)
```
File "/nix/store/62hlpn50p00r30jzz9n6wbwfk52i5k5b-koboldcpp-1.119/bin/.koboldcpp.unwrapped-wrapped", line 12955, in <module>
    main(launch_args=parser.parse_args(),default_args=parser.parse_args([]))
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/62hlpn50p00r30jzz9n6wbwfk52i5k5b-koboldcpp-1.119/bin/.koboldcpp.unwrapped-wrapped", line 11486, in main
    kcpp_main_process(args,global_memory,using_gui_launcher)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/62hlpn50p00r30jzz9n6wbwfk52i5k5b-koboldcpp-1.119/bin/.koboldcpp.unwrapped-wrapped", line 12134, in kcpp_main_process
    init_library() # Note: if blas does not exist and is enabled, program will crash.
    ~~~~~~~~~~~~^^
  File "/nix/store/62hlpn50p00r30jzz9n6wbwfk52i5k5b-koboldcpp-1.119/bin/.koboldcpp.unwrapped-wrapped", line 979, in init_library
    handle = ctypes.CDLL(os.path.join(dir_path, libname))
  File "/nix/store/xqnbm0vgqcq9b1b54c80qj9s0qhbwa08-python3-3.13.15/lib/python3.13/ctypes/__init__.py", line 361, in __init__
    self._handle = self._load_library(name, mode, handle, winmode)
                   ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xqnbm0vgqcq9b1b54c80qj9s0qhbwa08-python3-3.13.15/lib/python3.13/ctypes/__init__.py", line 403, in _load_library
    return _dlopen(name, mode)
OSError: /nix/store/62hlpn50p00r30jzz9n6wbwfk52i5k5b-koboldcpp-1.119/bin/koboldcpp_cublas.so: undefined symbol: cuMemRelease
```
