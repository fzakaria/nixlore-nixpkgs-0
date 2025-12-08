From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.13.0 -> 2.20.0, switch build to cmake
Date: Mon, 08 Dec 2025 19:17:59 +0000
Message-ID: <463497.rc2599829502@nixpkgs.nixlore.dev>
In-Reply-To: <463497.patch.7147c87d89de@nixpkgs.nixlore.dev>
References: <463497@nixpkgs.nixlore.dev> <463497.patch.7147c87d89de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463497#discussion_r2599829502
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tensorflow-lite/package.nix b/pkgs/by-name/te/tensorflow-lite/package.nix
> @@ -1,127 +1,427 @@
> [...]
>  
> -      # copy the libs and binaries into the output dir
> -      cp ./bazel-bin/tensorflow/lite/c/libtensorflowlite_c.so $out/lib
> -      cp ./bazel-bin/tensorflow/lite/libtensorflowlite.so $out/lib
> -      cp ./bazel-bin/tensorflow/lite/tools/benchmark/benchmark_model $out/bin
> -      cp ./bazel-bin/tensorflow/lite/tools/benchmark/benchmark_model_performance_options $out/bin
> +  postPatch = ''
> +      # for gcc compatibility.

nit: we normally only use two spaces here.
