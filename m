From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_shrinkray:_25.9.1-unstable-2025-09-11_=E2=86=92?= =?utf-8?q?_26.1.1.0?=
Date: Fri, 06 Feb 2026 05:15:49 +0000
Message-ID: <483827.rc2772331548@nixpkgs.nixlore.dev>
In-Reply-To: <483827.patch.fb245b31ec89@nixpkgs.nixlore.dev>
References: <483827@nixpkgs.nixlore.dev> <483827.patch.fb245b31ec89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483827#discussion_r2772331548
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shrinkray/package.nix b/pkgs/by-name/sh/shrinkray/package.nix
> @@ -1,49 +1,73 @@
> [...]
>    ];
>    nativeCheckInputs = with python3.pkgs; [
> +    pip
>      pytestCheckHook
>    ];
>  
> +  pytestFlags = [
> +    "--deselect=tests/test_tui_snapshots.py::test_pass_stats_modal" # https://github.com/DRMacIver/shrinkray/pull/47

```suggestion
  disabledTestPaths = [
    "tests/test_tui_snapshots.py::test_pass_stats_modal" # https://github.com/DRMacIver/shrinkray/pull/47
```
