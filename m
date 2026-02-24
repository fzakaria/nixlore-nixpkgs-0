From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: Add crucial packages to the standard shell environment
Date: Tue, 24 Feb 2026 21:49:40 +0000
Message-ID: <489519.rc2849721966@nixpkgs.nixlore.dev>
In-Reply-To: <489519.rc2817836907@nixpkgs.nixlore.dev>
References: <489519@nixpkgs.nixlore.dev> <489519.rc2817836907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489519#discussion_r2849721966
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
> @@ -77,6 +77,7 @@ let
>      #        ],
>      #     )
>      [
> +      bash

took some time to clone-checkout-build but repro-ed this one too 👍 
```console
$ bazel build @@sed+//:lib/stdlib_h_inline
...
ERROR: ...../external/sed+/BUILD.bazel:108:15: RunBinary external/sed+/lib/stdlib.h failed: (Exit 127): inline_bin.sh failed: error executing RunBinary command (from target @@sed+//:lib/stdlib_h_inline) bazel-out/k8-opt-exec-ST-d57f47055a04/bin/external/sed+/inline_bin.sh bazel-out/k8-opt/bin/external/sed+/lib/stdlib.h.pre_inline bazel-out/k8-opt/bin/external/sed+/lib/stdlib.h ... (remaining 10 arguments skipped)

Use --sandbox_debug to see verbose messages from the sandbox and retain the sandbox build root for debugging
env: 'bash': No such file or directory
```
and that target definition is
```starlark
external/sed+/BUILD.bazel:108:15
run_binary(
  name = "lib/stdlib_h_inline",
  tool = "@@sed+//:inline_sh",
  srcs = ["@@sed+//:lib/stdlib.h.pre_inline", "@@sed+//:lib/_Noreturn.h", "@@sed+//:lib/arg-nonnull.h", "@@sed+//:lib/c++defs.h", "@@sed+//:lib/static_assert.h", "@@sed+//:lib/warn-on-use.h"],
  outs = ["@@sed+//:lib/stdlib.h"],
  args = ["$(execpath lib/stdlib.h.pre_inline)", "$(execpath lib/stdlib.h)", "$(execpath lib/arg-nonnull.h)", "definition of _GL_ARG_NONNULL", "$(execpath lib/warn-on-use.h)", "definition of _GL_WARN_ON_USE", "$(execpath lib/_Noreturn.h)", "definition of _Noreturn", "$(execpath lib/c++defs.h)", "definitions of _GL_FUNCDECL_RPL", "$(execpath lib/static_assert.h)", "definition of static_assert"],
)
```
in turn `@@sed+//:inline_sh` is just a script with `#!/usr/bin/env bash`, it can be run via `bazel run` but fails in build action. Don't see a quick workaround here, well, except for
```console
$ bazel build --action_env=PATH=/run/current-system/sw/bin @@sed+//:lib/stdlib_h_inline
```
Not sure yet this should be recommended, so adding some bash would be a path for now..
