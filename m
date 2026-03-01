From: "3541" <3541@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_9: init at 9.0.1
Date: Sun, 01 Mar 2026 21:41:08 +0000
Message-ID: <476183.rc2869843399@nixpkgs.nixlore.dev>
In-Reply-To: <476183.rc2867385244@nixpkgs.nixlore.dev>
References: <476183@nixpkgs.nixlore.dev> <476183.rc2867385244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476183#discussion_r2869843399
X-GitHub-Login: 3541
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

I didn't specifically try /usr/bin/env bash, since I assumed it wouldn't work because of that linked issue. 

The script seems to get executed at least once *during* vendoring, so I am unsure whether we can entirely rely on the fixup. Nevertheless, will give this a try today.
