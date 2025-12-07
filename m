From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.amazon-ion: include c_ext module
Date: Sun, 07 Dec 2025 17:44:12 +0000
Message-ID: <461391.rc2596472995@nixpkgs.nixlore.dev>
In-Reply-To: <461391.rc2591099897@nixpkgs.nixlore.dev>
References: <461391@nixpkgs.nixlore.dev> <461391.rc2591099897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461391#discussion_r2596472995
X-GitHub-Login: dotlambda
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

```suggestion
  env.CMAKE_FLAGS = "-DCMAKE_SKIP_BUILD_RPATH=ON";
```
and maybe add a comment why `cmakeFlags` can't be used
