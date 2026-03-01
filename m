From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_9: init at 9.0.1
Date: Sun, 01 Mar 2026 15:57:22 +0000
Message-ID: <476183.rc2869279598@nixpkgs.nixlore.dev>
In-Reply-To: <476183.rc2867385244@nixpkgs.nixlore.dev>
References: <476183@nixpkgs.nixlore.dev> <476183.rc2867385244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476183#discussion_r2869279598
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

`#!/usr/bin/env bash` is generally good but
- inside Nix sandboxed builds there won't be `/usr/bin/env` present https://github.com/NixOS/nix/issues/1205
- also if some bazel rule resets PATH and actually relies on /usr/bin/env finding things in default FHS locations it needs extra fixing

So patching might be the way for now.

As for referencing store paths in vendor dep FOD (stage1) that's true, FOD shouldn't reference store paths (those are likely to be externally provided so output isn't really fixed), also that's the reason for `dontFixup=true`. But for 2nd step it's ok to start referencing nix store, automatic fixup hooks will try to do that already, things to try
- patch `#!/usr/bin/env bash` -> `#!/bin/bash` in stage1 - sounds wrong, but possibly stage2 of vendor deps fixup phase will replace it with nix store bash (and would've refused to replace /usr/bin/env bash)
- if that fails can try manually patching in vendor deps stage2
- or use bazel-level patching of rules_cc during bazel build but not in vendor deps
