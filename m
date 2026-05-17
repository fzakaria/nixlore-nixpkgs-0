From: "benbot" <benbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] odin: makes symlinks for wgpu-native library where odin expects and updates license to zlib
Date: Sun, 17 May 2026 14:43:25 +0000
Message-ID: <518950.c4471028426@nixpkgs.nixlore.dev>
In-Reply-To: <518950@nixpkgs.nixlore.dev>
References: <518950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518950#issuecomment-4471028426
X-GitHub-Login: benbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah welcome to graphics programming :sweat_smile: 

I have a similarly minimal example running on wayland with an nvidia graphics card with this flake devShell

```
  outputs = inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [ ];
      systems = [ "x86_64-linux" "aarch64-linux" ];
      perSystem = { config, self', inputs', pkgs, system, ... }: {
        devShells.default = pkgs.mkShell {
          MESA_VK_WSI = "wayland";
          LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath(with pkgs; [vulkan-loader wayland]);
          buildInputs = with pkgs; [
            (inputs'.mine.legacyPackages.odin.override{enableWgpu = true;})
            ols
            just
            libGL
            sdl3
            wgpu-native
            lldb
            gdb
          ];
        };
      };
      flake = { };
    };
```

but depending on the combination of OS, graphics card, driver version, underlying rendering api, and wayland or x11, different environment variables will need to be set to run. Especially in nonstandard environments like nixos.
Some of them can also change depending on which windowing api to use (native, SDL, GLFW, etc)
