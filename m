From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_shrinkray:_25.9.1-unstable-2025-09-11_=E2=86=92?= =?utf-8?q?_26.1.1.0?=
Date: Fri, 06 Feb 2026 23:33:35 +0000
Message-ID: <483827.rc2776435078@nixpkgs.nixlore.dev>
In-Reply-To: <483827.patch.fb245b31ec89@nixpkgs.nixlore.dev>
References: <483827@nixpkgs.nixlore.dev> <483827.patch.fb245b31ec89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483827#discussion_r2776435078
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shrinkray/package.nix b/pkgs/by-name/sh/shrinkray/package.nix
> @@ -1,47 +1,82 @@
> [...]
> +      tests/test_state.py \
> +      tests/test_subprocess_worker.py \
> +      tests/test_tui.py \
> +      tests/test_validation.py \
> +      --replace-fail '#!/bin/bash' '#!${lib.getExe bash}'
> +    substituteInPlace src/shrinkray/formatting.py \
> +      --replace-fail 'find_python_command("black")' '"${lib.getExe black}"' \
> +      --replace-fail 'which("clang-format")' '"${clang-tools}/bin/clang-format"'

Use `lib.getExe'`
