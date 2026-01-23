From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xla: init at unstable-2025-01-21
Date: Fri, 23 Jan 2026 19:14:34 +0000
Message-ID: <483141.rc2722501482@nixpkgs.nixlore.dev>
In-Reply-To: <483141.patch.20c34f99dfbd@nixpkgs.nixlore.dev>
References: <483141@nixpkgs.nixlore.dev> <483141.patch.20c34f99dfbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483141#discussion_r2722501482
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xl/xla/package.nix b/pkgs/by-name/xl/xla/package.nix
> @@ -0,0 +1,183 @@
> [...]
> +  # Configure XLA for CPU-only build using the official configure.py script.
> +  # This creates a xla_configure.bazelrc file with the appropriate options.
> +  # Using clang which matches XLA CI environment.
> +  preConfigure = ''
> +    ${pythonEnv}/bin/python ./configure.py \
> +      --backend=CPU \
> +      --host_compiler=CLANG \
> +      --clang_path=${clangStdenv.cc}/bin/clang

```suggestion
    ${lib.getExe pythonEnv} ./configure.py \
      --backend=CPU \
      --host_compiler=CLANG \
      --clang_path=${lib.getExe clangStdenv.cc}
```
