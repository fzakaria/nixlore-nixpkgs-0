From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkroot-utils: init at 0.5.3
Date: Tue, 14 Jul 2026 11:56:22 +0000
Message-ID: <536717.rc3578715371@nixpkgs.nixlore.dev>
In-Reply-To: <536717.patch.2974b4a36587@nixpkgs.nixlore.dev>
References: <536717@nixpkgs.nixlore.dev> <536717.patch.2974b4a36587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536717#discussion_r3578715371
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mkroot-utils/package.nix b/pkgs/by-name/mk/mkroot-utils/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    python3
> +  ];
> +
> +  prePatch = ''
> +    for f in CMakeLists.txt flash/flash.c pico/picoget.c; do
> +      substituteInPlace $f --replace-fail '/bin/ash' '${lib.getExe' busybox "ash"}'

```suggestion
      substituteInPlace CMakeLists.txt flash/flash.c pico/picoget.c --replace-fail '/bin/ash' '${lib.getExe' busybox "ash"}'
```

It supports passing multiple files, no need for a for loop

https://nixos.org/manual/nixpkgs/stable/#fun-substituteInPlace
