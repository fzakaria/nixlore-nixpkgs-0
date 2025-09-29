From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wyoming-piper: Attempt to use DefaultLogger but none has been registered
Date: Mon, 29 Sep 2025 12:37:06 +0000
Message-ID: <445723.c3346697567@nixpkgs.nixlore.dev>
In-Reply-To: <445723@nixpkgs.nixlore.dev>
References: <445723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445723#issuecomment-3346697567
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had this FileNotFound issue with 1.6.3.

version 2.0.0(#445344) just landed into nixpkgs-unstable and just like @Pizmovc in #444597 I am getting the same error.
```
Sep 29 12:23:43 nuc1 systemd[1]: Started Wyoming Piper server instance english.
Sep 29 12:23:44 nuc1 wyoming-piper[45878]: Error in cpuinfo: failed to parse processor information from /proc/cpuinfo
Sep 29 12:23:44 nuc1 wyoming-piper[45878]: terminate called after throwing an instance of 'onnxruntime::OnnxRuntimeException'
Sep 29 12:23:44 nuc1 wyoming-piper[45878]:   what():  /build/source/include/onnxruntime/core/common/logging/logging.h:371 static const onnxruntime::logging::Logger& onnxruntime::logging::LoggingManager::DefaultLogger() Attempt to use DefaultLogger but none has been registered.
```

Manually overriding the config like this fixes the issue and piper finally talks again.
```nix
    systemd.services."wyoming-piper-yourname" = {
      serviceConfig = {
        ProcSubset = lib.mkForce "all";
        # ProcSubset = lib.mkForce null; also works because "all" is the default
      };
    };
```

ProcSubset might have to be removed from https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/home-automation/wyoming/piper.nix#L193
