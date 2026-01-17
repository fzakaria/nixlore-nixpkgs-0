From: "kulczwoj" <kulczwoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixinsight: rewrite
Date: Sat, 17 Jan 2026 12:15:14 +0000
Message-ID: <480103.rc2701034617@nixpkgs.nixlore.dev>
In-Reply-To: <480103.rc2700599642@nixpkgs.nixlore.dev>
References: <480103@nixpkgs.nixlore.dev> <480103.rc2700599642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480103#discussion_r2701034617
X-GitHub-Login: kulczwoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixinsight/package.nix b/pkgs/by-name/pi/pixinsight/package.nix
> @@ -1,176 +1,161 @@
> [...]
> +  pixinsight = callPackage ./. { };
> +  inherit (pixinsight) pname version appname;
> +
> +  # For CUDA support (PixInsight only ships with `libtensorflow-cpu`)
> +  #
> +  # Some popular plugins (e.g. RC Astro plugins) check `libtensorflow.so` for
> +  # embedded `VERS_1.0` string, absent in variant shipped with `tensorflow-bin`
> +  libtensorflow-gpu = callPackage ./libtensorflow-gpu.nix { };

I've looked for other processes/plugins that use libtensorflow and from what I found all of them have this issue. I also checked that `libtensorflow-cpu` shipped with PixInsight does embed `VERS_1.0` string, so it looks like this is a compatibiliity requirement from PixInsight side. I did some further checking and it seems that this error comes not from a process/plugin, but PixInsight itself — on launch it installs processses into its internal runtime environment, and for each process getting installed PixInsight attempts to load its dependencies and errors out on loading `libtensorflow` that doesn't embed `VERS_1.0` string, resulting in processes depending on this library failing to get installed into PixInsight internal runtime environment.

I'm not sure what's the cause of this mismatch between libraries provided in [TensorFlow C API](https://www.tensorflow.org/install/lang_c) (https://github.com/tensorflow/tensorflow/blob/master/tensorflow/c/c_api.h) used by PixInsight (and thus its plugins) and the ones from Python builds, shipped with `tensorflow-bin`.

So given this I see no point in using library shipped with `tensorflow-bin`.

I will update the comment to indicate that it seems to be PixInsight's requirement on `libtensorflow`.
