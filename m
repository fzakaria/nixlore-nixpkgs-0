From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_lib/types:_fix_either_lazy_value_regression_in_?= =?utf-8?q?case_of_non-matching_v=E2=80=A6?=
Date: Mon, 01 Sep 2025 12:17:39 +0000
Message-ID: <438558.rc2313795763@nixpkgs.nixlore.dev>
In-Reply-To: <438558.patch.98a230315345@nixpkgs.nixlore.dev>
References: <438558@nixpkgs.nixlore.dev> <438558.patch.98a230315345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438558#discussion_r2313795763
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -106,6 +106,14 @@ let
>      in
>      if invalidDefs != [ ] then { message = "Definition values: ${showDefs invalidDefs}"; } else null;
>  
> +  # Compat helper for merge to safely access the .value of merge.v2

The old type interface also allowed the merged value to be accessed without checking the definitions. It was the module system's responsibility to throw the definition errors, so the caller's responsibility.
Haven't we preserved that pattern for checkAndMerge?
Calling this a compat helper suggests that v1 didn't behave that way, but it did.
