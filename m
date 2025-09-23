From: "Pizmovc" <Pizmovc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.wyoming.piper.<name>.useCuda` uses unknown option `config.cudaSupport`
Date: Tue, 23 Sep 2025 07:22:55 +0000
Message-ID: <444597.c3322741447@nixpkgs.nixlore.dev>
In-Reply-To: <444597@nixpkgs.nixlore.dev>
References: <444597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444597#issuecomment-3322741447
X-GitHub-Login: Pizmovc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure where to continue the discussion, here or on the PR.

It produces a different issue:

```
Sep 23 09:16:47 brutus systemd[1]: Started Wyoming Piper server instance myPiperServer.
Sep 23 09:16:47 brutus wyoming-piper[4926]: Error in cpuinfo: failed to parse processor information from /proc/cpuinfo
Sep 23 09:16:47 brutus wyoming-piper[4926]: terminate called after throwing an instance of 'onnxruntime::OnnxRuntimeException'
Sep 23 09:16:47 brutus wyoming-piper[4926]:   what():  /build/source/include/onnxruntime/core/common/logging/logging.h:371 static const onnxruntime::logging::Logger& onnxruntime::logging::LoggingManager::DefaultLogger() Attempt to use DefaultLogger but none has been registered.
Sep 23 09:16:48 brutus systemd[1]: wyoming-piper-myPiperServer.service: Main process exited, code=dumped, status=6/ABRT
Sep 23 09:16:48 brutus systemd[1]: wyoming-piper-myPiperServer.service: Failed with result 'core-dump'.
Sep 23 09:16:48 brutus systemd[1]: wyoming-piper-myPiperServer.service: Consumed 499ms CPU time, 26.7M memory peak, 1.3M read from disk.
```

I'm able to get the proc info:

```shell
❯ cat /proc/cpuinfo | head
processor	: 0
vendor_id	: AuthenticAMD
cpu family	: 23
model		: 49
model name	: AMD EPYC 7402P 24-Core Processor
stepping	: 0
microcode	: 0x830107c
cpu MHz		: 933.516
cache size	: 512 KB
physical id	: 0
```

Here are the input and the overlay I used to override the packages (in case I did it wrong):

```nix
piper-patch = {
  url = "https://github.com/NixOS/nixpkgs/pull/445344.patch";
  flake = false;
};
......
(
  final: prev:
  let
    # Create patched nixpkgs completely independently to avoid recursion
    patchedPkgs =
      import
        (inputs.nixos-unstable.legacyPackages.${prev.system}.applyPatches {
          name = "nixpkgs-patched";
          src = inputs.nixos-unstable;
          patches = [ inputs.piper-patch ];
        })
        {
          inherit (prev) system config;
        };
  in
  {
    # Inherit packages that likely benefit from the patch
    inherit (patchedPkgs) piper wyoming-piper;
  }
)
```
