From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_9: init at 9.0.1
Date: Sat, 28 Feb 2026 11:23:11 +0000
Message-ID: <476183.rc2867385244@nixpkgs.nixlore.dev>
In-Reply-To: <476183.patch.81f13fc69038@nixpkgs.nixlore.dev>
References: <476183@nixpkgs.nixlore.dev> <476183.patch.81f13fc69038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476183#discussion_r2867385244
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_9/patches/examples/rules_cc.patch b/pkgs/by-name/ba/bazel_9/patches/examples/rules_cc.patch
> @@ -0,0 +1,11 @@
> +diff --git a/cc/private/toolchain/generate_system_module_map.sh b/cc/private/toolchain/generate_system_module_map.sh
> +index 6bcbd85..b5e4f2c 100755
> +--- a/cc/private/toolchain/generate_system_module_map.sh
> ++++ b/cc/private/toolchain/generate_system_module_map.sh
> +@@ -1,4 +1,4 @@
> +-#!/usr/bin/env bash
> ++#!/bin/sh

looking at https://raw.githubusercontent.com/bazelbuild/rules_cc/refs/heads/main/cc/private/toolchain/generate_system_module_map.sh
this script shouldn't correctly work correctly with /bin/sh
```
line 20:
if [[ "$OSTYPE" == darwin* ]]; then
   ^------------------------^ SC3010 (warning): In POSIX sh, [[ ]] is undefined.
       ^-----^ SC3028 (warning): In POSIX sh, OSTYPE is undefined.
                ^-- SC3014 (warning): In POSIX sh, == in place of = is undefined.
```
