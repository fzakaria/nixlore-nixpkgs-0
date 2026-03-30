From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: fix cross-compilation
Date: Mon, 30 Mar 2026 07:47:58 +0000
Message-ID: <504885.rc3008117446@nixpkgs.nixlore.dev>
In-Reply-To: <504885.patch.18a283c05f5a@nixpkgs.nixlore.dev>
References: <504885@nixpkgs.nixlore.dev> <504885.patch.18a283c05f5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504885#discussion_r3008117446
X-GitHub-Login: dramforever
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

Could `CMAKE_CROSSCOMPILING_EMULATOR` help? There are some examples in-tree https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20CMAKE_CROSSCOMPILING_EMULATOR&type=code

See also https://github.com/microsoft/onnxruntime/blob/main/cmake/riscv64.toolchain.cmake - to be clear, you shouldn't need this file in Nixpkgs, since the Nixpkgs cross compilation infrastructure should be enough.
