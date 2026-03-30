From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: fix cross-compilation
Date: Mon, 30 Mar 2026 15:45:14 +0000
Message-ID: <504885.rc3010655060@nixpkgs.nixlore.dev>
In-Reply-To: <504885.rc3008117446@nixpkgs.nixlore.dev>
References: <504885@nixpkgs.nixlore.dev> <504885.rc3008117446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504885#discussion_r3010655060
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
> @@ -21,7 +21,7 @@
>    protobuf,
>    microsoft-gsl,
>    darwinMinVersionHook,
> -  pythonSupport ? true,
> +  pythonSupport ? (stdenv.buildPlatform.canExecute stdenv.hostPlatform),

I looked into it and onnxruntime's CMake doesn't use `try_run()` or run any target binaries during the build. So `CMAKE_CROSSCOMPILING_EMULATOR` wouldn't actually change anything here.

The `pythonSupport` issue is also outside CMake. It's `setup.py bdist_wheel` in `postBuild` that needs a host platform Python.

And cmake.nix already sets `CMAKE_CROSSCOMPILING_EMULATOR=env` when `canExecute` is true, so that case is covered at the infrastructure level.
