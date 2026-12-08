From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvisor: build with Bazel and install the sidecar binaries, 20261116.0 -> 20261130.0
Date: Tue, 08 Dec 2026 13:30:57 +0000
Message-ID: <597243.c7518533932@nixpkgs.nixlore.dev>
In-Reply-To: <597243@nixpkgs.nixlore.dev>
References: <597243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597243#issuecomment-7518533932
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you a lot for this work, I ran into this need because Grist is now broken due to the lack of the sidecar binaries.

You did a lot of great work and I hate to be this guy, but I wonder if we should really usher under a Bazel-driven build for gVisor which succeeded into avoiding that.

On my side, I constructed something like that in my own overlay:
```nix
    subPackages = (old.subPackages or [ ]) ++ [
      "runsc/cmd/sentry"
      "runsc/checkpointgofer"
      "runsc/cmd/netgofer"
      "runsc/cmd/metricserver"
    ];
    postInstall = (old.postInstall or "") + ''
      mkdir -p $out/bin/gvisor-bin
      mv $out/bin/sentry $out/bin/gvisor-bin/gvisor_sentry
      mv $out/bin/checkpointgofer $out/bin/gvisor-bin/checkpointgofer
      mv $out/bin/netgofer $out/bin/gvisor-bin/runsc-netgofer
      mv $out/bin/metricserver $out/bin/gvisor-bin/runsc-metric-server

      freestanding="-Os -ffreestanding -fno-sanitize=all -fno-stack-protector \
        -fno-asynchronous-unwind-tables -fno-unwind-tables -static -nostdlib \
        -nostartfiles -Wl,--build-id=none -Wl,--gc-sections -Wl,-n -Wl,-s \
        -fno-pie -no-pie"
      $CC $freestanding -o $out/bin/gvisor-bin/gvisor-sentry-prewarmer runsc/prewarmer/prewarmer.c
      $CC $freestanding -o $out/bin/gvisor-bin/runsc-fd-parking runsc/fdparking/fdparking.c
      $CC $freestanding -o $out/bin/gvisor-bin/gvisor-proc-umounter runsc/procumounter/procumounter.c
    '';
```

with no significant change to the existing gVisor packaging. I'm not gVisor maintainer (I would step up if this was needed as this is an important piece of software for me nowadays), so this is really more a suggestion, WDYT?

Either way, I'm happy to help you get the bump over the finish line. Don't hesitate to ping me as you see fit.
