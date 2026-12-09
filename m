From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/18]_linux:_trivial_builder_clean=E2=80=90ups?=
Date: Wed, 09 Dec 2026 04:29:40 +0000
Message-ID: <571141.rc4851622983@nixpkgs.nixlore.dev>
In-Reply-To: <571141.patch.f64e61c6941c@nixpkgs.nixlore.dev>
References: <571141@nixpkgs.nixlore.dev> <571141.patch.f64e61c6941c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571141#discussion_r4851622983
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
> @@ -278,6 +325,10 @@ lib.makeOverridable (
>  
>      makeFlags = [
>        "O=$(buildRoot)"
> +      "KBUILD_BUILD_TIMESTAMP=@$(SOURCE_DATE_EPOCH)"

Setting this breaks `uname -a` and prints an epoch string instead of a useful date. Just a minor deviation from the usual behavior.
