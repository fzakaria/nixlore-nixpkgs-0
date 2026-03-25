From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vibe-audio-visualizer: init at 3.0.0
Date: Wed, 25 Mar 2026 23:43:45 +0000
Message-ID: <495129.rc2991695197@nixpkgs.nixlore.dev>
In-Reply-To: <495129.rc2971808066@nixpkgs.nixlore.dev>
References: <495129@nixpkgs.nixlore.dev> <495129.rc2971808066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495129#discussion_r2991695197
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vibe-audio-visualizer/package.nix b/pkgs/by-name/vi/vibe-audio-visualizer/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  ];
> +
> +  # tests require a gpu (which requires `hardware.graphics.enable = true`)
> +  doCheck = false;
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/vibe \
> +      --suffix LD_LIBRARY_PATH : ${

I have tried
```nix
buildInputs = [
    vulkan-tools
  ] ++ runtimeDependencies;

  runtimeDependencies = [
    alsa-lib
    libgbm
    libGL
    libxkbcommon
    # Without vulkan-loader present, wgpu won't find any adapter
    vulkan-loader
    vulkan-validation-layers
    # Without wayland in library path, this warning is raised:
    # "No windowing system present. Using surfaceless platform"
    wayland
  ];

  # tests require a gpu (which requires `hardware.graphics.enable = true`)
  doCheck = false;

  buildType = "debug";

  postInstall = ''
    patchelf --set-rpath "${lib.makeLibraryPath runtimeDependencies}" ${placeholder "out"}/bin/vibe
  '';
```
but doing so gives me
```
warning: Git tree '/home/tornax/projects/nixpkgs' is dirty
  ERROR vibe: The wayland library could not be loaded
    at vibe/src/main.rs:62

Error: Fatal error
```
I have no idea how to fix that otherwise.
