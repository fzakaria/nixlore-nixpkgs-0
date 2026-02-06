From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_shrinkray:_25.9.1-unstable-2025-09-11_=E2=86=92?= =?utf-8?q?_26.1.1.0?=
Date: Fri, 06 Feb 2026 06:54:44 +0000
Message-ID: <483827.rc2772614154@nixpkgs.nixlore.dev>
In-Reply-To: <483827.rc2772328138@nixpkgs.nixlore.dev>
References: <483827@nixpkgs.nixlore.dev> <483827.rc2772328138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483827#discussion_r2772614154
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shrinkray/package.nix b/pkgs/by-name/sh/shrinkray/package.nix
> @@ -1,49 +1,73 @@
> [...]
> +    textual
> +    textual-plotext
>      humanize
>      libcst
>      exceptiongroup
>      binaryornot
>    ];
> +  propagatedNativeBuildInputs = [

`shrinkray` looks for `black` at runtime in `PATH`: https://github.com/DRMacIver/shrinkray/blob/v26.1.1.0/src/shrinkray/formatting.py#L41

`minisat` was a mistake, moved to `nativeCheckInputs`.
