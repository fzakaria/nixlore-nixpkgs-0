From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canokey-qemu: 0-unstable-2023-06-06 -> 0-unstable-2026-03-24, unbreak
Date: Wed, 01 Apr 2026 22:18:42 +0000
Message-ID: <504226.rc3024941969@nixpkgs.nixlore.dev>
In-Reply-To: <504226.patch.7272b6ad4d63@nixpkgs.nixlore.dev>
References: <504226@nixpkgs.nixlore.dev> <504226.patch.7272b6ad4d63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504226#discussion_r3024941969
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/canokey-qemu/package.nix b/pkgs/by-name/ca/canokey-qemu/package.nix
> @@ -3,29 +3,30 @@
> [...]
> -    ./canokey-qemu-memcpy.patch
> -  ];
> -
>    postPatch = ''
>      substituteInPlace canokey-core/CMakeLists.txt \
> -      --replace "COMMAND git describe --always --tags --long --abbrev=8 --dirty >>" "COMMAND echo '$rev' >>"
> -  '';
> +      --replace "git describe --always --tags --long --abbrev=8 --dirty >>" "echo '$rev' >>"

```suggestion
      --replace-fail "git describe --always --tags --long --abbrev=8 --dirty >>" "echo '$rev' >>"
```
