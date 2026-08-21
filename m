From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qaul, qauld: init at 2.0.0-rc.6
Date: Fri, 21 Aug 2026 10:09:30 +0000
Message-ID: <549249.rc3829361326@nixpkgs.nixlore.dev>
In-Reply-To: <549249.patch.e7a14e616d14@nixpkgs.nixlore.dev>
References: <549249@nixpkgs.nixlore.dev> <549249.patch.e7a14e616d14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549249#discussion_r3829361326
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qa/qaul/package.nix b/pkgs/by-name/qa/qaul/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  # liblibqaul.so via qauld; libGL + opengl-driver for Flutter/epoxy.
> +  runtimeDependencies = [
> +    qauld
> +    libGL
> +  ];
> +
> +  extraWrapProgramArgs = ''
> +    --prefix LD_LIBRARY_PATH : ${addDriverRunpath.driverLink}/lib

```suggestion
    --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ addDriverRunpath.driverLink ]}
```
