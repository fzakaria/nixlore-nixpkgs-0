From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_lib/types:_fix_either_lazy_value_regression_in_?= =?utf-8?q?case_of_non-matching_v=E2=80=A6?=
Date: Mon, 01 Sep 2025 13:43:37 +0000
Message-ID: <438558.rc2314005987@nixpkgs.nixlore.dev>
In-Reply-To: <438558.patch.98a230315345@nixpkgs.nixlore.dev>
References: <438558@nixpkgs.nixlore.dev> <438558.patch.98a230315345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438558#discussion_r2314005987
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -715,7 +723,7 @@ let
>            merge = {
>              __functor =
>                self: loc: defs:
> -              (self.v2 { inherit loc defs; }).value;
> +              checkHeadError loc description (self.v2 { inherit loc defs; });

These could turn out to be a problem, as they don't follow the original interface.
