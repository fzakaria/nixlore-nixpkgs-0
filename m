From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: Add crucial packages to the standard shell environment
Date: Tue, 17 Feb 2026 07:41:04 +0000
Message-ID: <489519.rc2815434240@nixpkgs.nixlore.dev>
In-Reply-To: <489519.rc2795541852@nixpkgs.nixlore.dev>
References: <489519@nixpkgs.nixlore.dev> <489519.rc2795541852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489519#discussion_r2815434240
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
> @@ -87,6 +88,7 @@ let
>        gnused
>        gnutar
>        gzip
> +      python3

Repro works for me too, and with `bazel test --@rules_python//python/config_settings:bootstrap_impl=script ...` it fails with
```
Executing tests from //:some_test
-----------------------------------------------------------------------------
Could not start dynamically linked executable: ...../execroot/_main/bazel-out/k8-fastbuild/bin/some_test.runfiles/_main/_some_test.venv/bin/python3
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```
which is another can of worms of even hermetic rules compatibility with NixOS without FHS wrapper..

Will have a little closer look. Also maybe this default shell could be runtime-parameterized for faster investigation&experimentation in future (and maybe that even could be submitted upstream)
