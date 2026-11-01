From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gpu-screen-recorder{,-gtk,-notification,-ui}: modernize
Date: Sun, 01 Nov 2026 13:26:59 +0000
Message-ID: <580322.c6558582252@nixpkgs.nixlore.dev>
In-Reply-To: <580322@nixpkgs.nixlore.dev>
References: <580322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580322#issuecomment-6558582252
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like these checks were added [here](https://git.dec05eba.com/gpu-screen-recorder/commit/?id=795685ceb5eda9e2a0007619d7e4b5de30773d43) and [here](https://git.dec05eba.com/gpu-screen-recorder/commit/?id=7f4662f31eec73a4627dd233e6af24fe46a2ce27). I'm assuming nvenc hasn't worked on the nix package since.

There's a flag for including a static ffmpeg build, but that's definitely the least-preferred option.

Trying to determine if this is an ffmpeg/nixpkgs issue, or something we need to patch specifically in GSR. Please run these tests and share the logs if you have time. **Disclaimer: drafted with Claude Code**.

ffmpeg alone: (if fails, ffmpeg problem, not GSR)

``` bash
nvidia-smi --query-gpu=driver_version --format=csv,noheader | tee -a gsr-test.log
for ff in ffmpeg_7 ffmpeg_8 ffmpeg_9; do
  {
    echo "=== ffmpeg only: $ff"
    nix shell --extra-experimental-features 'nix-command flakes' "github:keenanweaver/nixpkgs/ef5d4793f05fd00494a917424e657552864231f1#$ff" -c \
      ffmpeg -hide_banner -loglevel verbose -f lavfi -i testsrc2=s=1280x720:r=30 -t 2 -c:v h264_nvenc -f null -
    echo "exit code: $?"
  } 2>&1 | tee -a gsr-test.log
done
```

gsr from this PR with each ffmpeg:

``` bash
for ff in ffmpeg_7 ffmpeg_8 ffmpeg_9; do
  nix-build --impure --extra-experimental-features 'nix-command flakes' -o gsr-$ff --argstr ff $ff -E '{ ff }: let pkgs = (builtins.getFlake
"github:keenanweaver/nixpkgs/ef5d4793f05fd00494a917424e657552864231f1").legacyPackages.x86_64-linux; in pkgs.gpu-screen-recorder.override { ffmpeg = pkgs.${ff}; }'
  gsr=./gsr-$ff/bin/gpu-screen-recorder
  mon=$($gsr --list-monitors 2>/dev/null | head -1 | cut -d'|' -f1)
  {
    echo "=== gsr PR: $ff on $mon"
    $gsr --info
    timeout -s INT 5 $gsr -w "$mon" -f 60 -k h264 -encoder gpu -fallback-cpu-encoding no -v yes -o /tmp/gsr-$ff.mp4
    echo "exit code: $?"
  } 2>&1 | tee -a gsr-test.log
done
```

unmodified nixos-unstable package (gsr 6.1.4, ffmpeg 9.0.2):

``` bash
nix shell --extra-experimental-features 'nix-command flakes' github:NixOS/nixpkgs/nixos-unstable#gpu-screen-recorder -c sh -c '
  mon=$(gpu-screen-recorder --list-monitors 2>/dev/null | head -1 | cut -d"|" -f1)
  echo "=== gsr unstable on $mon"
  gpu-screen-recorder --info
  timeout -s INT 5 gpu-screen-recorder -w "$mon" -f 60 -k h264 -encoder gpu -fallback-cpu-encoding no -v yes -o /tmp/gsr-unstable.mp4
  echo "exit code: $?"
' 2>&1 | tee -a gsr-test.log
```

before the ffmpeg checks were made:

``` bash
nvidia-smi --query-gpu=driver_version --format=csv,noheader | tee -a gsr600.log
for ff in ffmpeg_9 ffmpeg_8 ffmpeg_7; do
  nix-build --impure --extra-experimental-features 'nix-command flakes' -o gsr600-$ff --argstr ff $ff -E '{ ff }: let pkgs = (builtins.getFlake 
"github:keenanweaver/nixpkgs/ef5d4793f05fd00494a917424e657552864231f1").legacyPackages.x86_64-linux; in (pkgs.gpu-screen-recorder.override { ffmpeg = pkgs.${ff}; }).overrideAttrs { version = "6.0.0"; doInstallCheck = false; src 
= pkgs.fetchgit { url = "https://repo.dec05eba.com/gpu-screen-recorder"; tag = "6.0.0"; hash = "sha256-DGaPCIH+gTjC07rlB5z3RJBl6SV3Dy/4T97Mg/gcAkM="; }; }'
  gsr=./gsr600-$ff/bin/gpu-screen-recorder
  mon=$($gsr --list-monitors 2>/dev/null | head -1 | cut -d'|' -f1)
  {
    echo "=== $ff on $mon"
    $gsr --info
    timeout -s INT 5 $gsr -w "$mon" -f 60 -k h264 -encoder gpu -fallback-cpu-encoding no -v yes -o /tmp/gsr600-$ff.mp4
    echo "exit code: $?"
  } 2>&1 | tee -a gsr600.log
done
```

Should this be considered a blocker? Recording still works, just obviously not ideal. I'm assuming it's already broken in unstable. I would love for the module test to verify all recording types for us, but I don't think that's possible.
