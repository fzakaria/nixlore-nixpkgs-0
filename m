From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: fix cross-compilation
Date: Mon, 30 Mar 2026 15:53:48 +0000
Message-ID: <504885.rc3010700966@nixpkgs.nixlore.dev>
In-Reply-To: <504885.rc3008117446@nixpkgs.nixlore.dev>
References: <504885@nixpkgs.nixlore.dev> <504885.rc3008117446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504885#discussion_r3010700966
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

Well, you mentioned FindPython earlier so I was basing this off of https://cmake.org/cmake/help/latest/module/FindPython.html and the linked toolchains file, which both seem to indicate that CMAKE_CROSSCOMPILING_EMULATOR is required for cross compilation.

... but I'll admit that I didn't notice the postBuild at all. That's... interesting.
