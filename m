From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.amazon-ion: include c_ext module
Date: Sun, 07 Dec 2025 17:32:47 +0000
Message-ID: <461391.rc2596465493@nixpkgs.nixlore.dev>
In-Reply-To: <461391.rc2591099897@nixpkgs.nixlore.dev>
References: <461391@nixpkgs.nixlore.dev> <461391.rc2591099897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461391#discussion_r2596465493
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amazon-ion/default.nix b/pkgs/development/python-modules/amazon-ion/default.nix
> @@ -26,12 +28,45 @@ buildPythonPackage rec {
> [...]
> +      url = "https://github.com/amazon-ion/ion-c/commit/46aebb0b650a4cf61425ef1a8e78e2443023e853.patch?full_index=1";
> +      hash = "sha256-5qzSbZV9Oe5soJzkyCtVtWejedLEjAz7yuVotATPmbs=";
> +      stripLen = 1;
> +      extraPrefix = "ion-c/";
> +    })
> +  ];
> +
> +  CMAKE_FLAGS = "-DCMAKE_SKIP_BUILD_RPATH=ON";

With this suggestion I still get

```
       > checking for references to /build/ in /nix/store/qndaryph6g1yzl2140w80yg5xn5pbb7w-python3.13-amazon-ion-0.13.0...
       > RPATH of binary /nix/store/qndaryph6g1yzl2140w80yg5xn5pbb7w-python3.13-amazon-ion-0.13.0/lib/python3.13/site-packages/amazon/ion/ion-c-build/lib/libionc.so contains a forbidden reference to /build/
       > RPATH of binary /nix/store/qndaryph6g1yzl2140w80yg5xn5pbb7w-python3.13-amazon-ion-0.13.0/lib/python3.13/site-packages/amazon/ion/ion-c-build/lib/libionc.so.1.1.2 contains a forbidden reference to /build/
       > Some binaries contain forbidden references to /build/. Check the error above!
```

Just to make sure it is clear. This is for building CMake project pulled in via Git submodule. That one is started from that custom `install.py` that is modified to avoid re-downloading it.

See also

```nix
dontUseCmakeConfigure = true; # CMake invoked by install.py
```

I suspect that `cmakeFlags` is to pass flags when we configure with CMake in arguments.  
It would require more changes in `install.py` or more likely inject shim script there to honor `cmakeFlags`.
