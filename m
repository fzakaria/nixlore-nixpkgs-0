From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm: unbreak flang flags and add GPU OpenMP offloading
Date: Sat, 26 Sep 2026 17:30:17 +0000
Message-ID: <564489.rc4112157012@nixpkgs.nixlore.dev>
In-Reply-To: <564489.patch.2adb5a82e40f@nixpkgs.nixlore.dev>
References: <564489@nixpkgs.nixlore.dev> <564489.patch.2adb5a82e40f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564489#discussion_r4112157012
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/offload/default.nix b/pkgs/development/compilers/llvm/common/offload/default.nix
> @@ -0,0 +1,160 @@
> [...]
> +  # We create a directory where bin/clang and lib/clang/<version>/ coexist
> +  # via symlinks, so clang finds its resource directory through the default
> +  # relative path — no wrapper script needed.
> +  clangForOffload =
> +    if cudaSupport || rocmSupport then
> +      runCommand "clang-with-resource-dir" { } ''
> +        mkdir -p $out/bin $out/lib/clang/${lib.versions.major version}
> +        ln -s ${clang-unwrapped}/bin/clang $out/bin/clang

Get from build LLVM packages
