From: "coder0x6675" <coder0x6675@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vital: OpenGL UI issue on NixOS, wayland, amdgpu on x86_64-linux
Date: Sat, 18 Apr 2026 00:54:59 +0000
Message-ID: <506284.c4272217000@nixpkgs.nixlore.dev>
In-Reply-To: <506284@nixpkgs.nixlore.dev>
References: <506284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506284#issuecomment-4272217000
X-GitHub-Login: coder0x6675
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is an update on the issue.

Another potential solution is to run Vital with `LIBGL_ALWAYS_SOFTWARE=1 Vital`, which will run graphics on the CPU instead of the GPU.

For a more declarative approach, run `nix run --impure github:nix-community/nixGL -- Vital` *once* (and make sure not to garbage collect), to let NixGL download the necessary Mesa version. Then add the following snippet to the nix configuration:

``` nix
nixpkgs.overlays = [(final: prev: {

  # For the standalone
  vital = prev.vital.overrideAttrs (old: {
    postFixup = (old.postFixup or "") + ''
      wrapProgram $out/bin/Vital \
        --prefix LD_LIBRARY_PATH : "/nix/store/zm9vsqqz6y4ss2kws9j6caj52wav2v49-mesa-25.0.5/lib:/nix/store/32z9wfjbi4ybp3g9vblafgz92731bqp3-mesa-25.0.5/lib:/nix/store/kxfp8jh8xyd8f24hr0l21ssbikwn0qan-mesa_glxindirect/lib:/nix/store/sq50878z0rdxwdyjw3fvbgf6wkpcnpcp-libglvnd-1.7.0/lib"
    '';
  });

  # For running in a DAW (in this example, Bitwig)
  bitwig-studio = prev.bitwig-studio.overrideAttrs (old: {
    postFixup = (old.postFixup or "") + ''
      wrapProgram $out/bin/bitwig-studio \
        --prefix LD_LIBRARY_PATH : "/nix/store/zm9vsqqz6y4ss2kws9j6caj52wav2v49-mesa-25.0.5/lib:/nix/store/32z9wfjbi4ybp3g9vblafgz92731bqp3-mesa-25.0.5/lib:/nix/store/kxfp8jh8xyd8f24hr0l21ssbikwn0qan-mesa_glxindirect/lib:/nix/store/sq50878z0rdxwdyjw3fvbgf6wkpcnpcp-libglvnd-1.7.0/lib"
    '';
  });

})];
```

After lots of shameless consulting with Claude it seems like a regression of Mesa, and not an issue of Vital:

> The real fix is a Mesa bug report. You have extremely precise information: Mesa 25.0.5 works, Mesa 26.0.4 crashes, GPU is Navi 48 (gfx1201), the crash is SEGV_ACCERR immediately after DRM_IOCTL_SYNCOBJ_DESTROY in a GL thread. That's enough for Mesa developers to bisect it. Filing at https://gitlab.freedesktop.org/mesa/mesa/-/issues would be the right move — this is their bug, not Vital's and not nixpkgs.

Honestly, this is above my level of competence. I don't want to be the guy who uploads vibecoded bugs and wastes everyones time. Perhaps someone more experienced could verify this and help me by filing a proper bugreport for Mesa?

On a sidenote that may or may not be related, trying to start Vital with `AMD_USERQ=1` makes it crash immediately on startup. Solve it by clearing the variable before launching: `AMD_USERQ= Vital`.
