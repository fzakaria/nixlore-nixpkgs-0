From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prime-agent: init at 0.7.0
Date: Sat, 08 Aug 2026 16:10:21 +0000
Message-ID: <550244.rc3741040920@nixpkgs.nixlore.dev>
In-Reply-To: <550244.r4889151916@nixpkgs.nixlore.dev>
References: <550244@nixpkgs.nixlore.dev> <550244.r4889151916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550244#discussion_r3741040920
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prime-agent/package.nix b/pkgs/by-name/pr/prime-agent/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +      --set PI_PACKAGE_DIR "$packageDir" \
> +      --set PI_SKIP_VERSION_CHECK 1 \
> +      --set UV_PYTHON_PREFERENCE system \
> +      --set UV_PYTHON_DOWNLOADS never \
> +      ${lib.optionalString stdenv.hostPlatform.isLinux "--prefix LD_LIBRARY_PATH : ${
> +        lib.makeLibraryPath [ stdenv.cc.cc.lib ]
> +      } \\"}
> +      --prefix PATH : ${lib.makeBinPath runtimePath}

As is, this breaks on non-Linux/darwin, because the trailing backslash is absent, the simple fix is to move the `--prefix PATH` before conditional arguments

```suggestion
      --prefix PATH : ${lib.makeBinPath runtimePath} \
      ${lib.optionalString stdenv.hostPlatform.isLinux "--prefix LD_LIBRARY_PATH : ${
        lib.makeLibraryPath [ stdenv.cc.cc.lib ]
      }"}
```
