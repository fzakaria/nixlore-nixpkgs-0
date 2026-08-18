From: "Havunen" <Havunen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitcomet: init at 0.2.0
Date: Tue, 18 Aug 2026 10:56:45 +0000
Message-ID: <553870.c5327193727@nixpkgs.nixlore.dev>
In-Reply-To: <553870@nixpkgs.nixlore.dev>
References: <553870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553870#issuecomment-5327193727
X-GitHub-Login: Havunen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitComet users requested adding GitComet to nix. https://github.com/Auto-Explore/GitComet/issues/340


When I try to run gitcomet nix build locally on Arch linux the program crashes:

```
./result/bin/gitcomet

thread 'main' (11426) panicked at crates/gitcomet-ui-gpui/src/app.rs:566:9:
failed to open main GitComet window: Failed to create surface: Failed to create surface for any enabled backend: {}
This is usually a GPU/display problem, not a GitComet bug. If you just updated your system (kernel, mesa, or vulkan drivers), reboot. For per-adapter details, relaunch with RUST_LOG=info.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
Failed to launch GPUI browser UI: main GPUI window launch panicked: failed to open main GitComet window: Failed to create surface: Failed to create surface for any enabled backend: {}
This is usually a GPU/display problem, not a GitComet bug. If you just updated your system (kernel, mesa, or vulkan drivers), reboot. For per-adapter details, relaunch with RUST_LOG=info.
```

Analysing the issue with GPT 5.6 points to following: 

```
• Normally, no. On NixOS:

  - hardware.graphics.enable creates /run/opengl-driver containing the configured GPU drivers (/home/sampo/git/nixpkgs/nixos/modules/hardware/graphics.nix:121).
  - NVIDIA’s Nix package rewrites the Vulkan ICD manifest to use an absolute Nix-store path for libGLX_nvidia.so (/home/sampo/git/nixpkgs/pkgs/os-specific/linux/
  nvidia-x11/builder.sh:75).
  - Therefore, GitComet’s existing vulkan-loader RUNPATH should work without nixGL.

  The failure is specific to using Nix packages on Arch: Arch’s ICD manifest names libGLX_nvidia.so.0 but the Nix process cannot search /usr/lib.
```
That sounds correct to me.  Is this a blocker for the package to be added? And if it is what is the recommended solution?
