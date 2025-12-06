From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.amazon-ion: include c_ext module
Date: Sat, 06 Dec 2025 16:27:14 +0000
Message-ID: <461391.rc2595094063@nixpkgs.nixlore.dev>
In-Reply-To: <461391.rc2591099897@nixpkgs.nixlore.dev>
References: <461391@nixpkgs.nixlore.dev> <461391.rc2591099897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461391#discussion_r2595094063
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

```
       > RPATH of binary /nix/store/v23ms8k7bcgfijxk9agdq2yc0w33q1qv-python3.12-amazon-ion-0.13.0/lib/python3.12/site-packages/amazon/ion/ion-c-build/lib/libionc.so contains a forbidden reference to /build/
```
*(see [this comment](https://github.com/NixOS/nixpkgs/issues/461284#issuecomment-3529931922))*

I found this solution in other packages and adopted here (see [github search](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%22CMAKE_SKIP_BUILD_RPATH%3DON%22&type=code)).  

Please let me know if there is better option
