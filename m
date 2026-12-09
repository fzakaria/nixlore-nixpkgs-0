From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/18]_linux:_trivial_builder_clean=E2=80=90ups?=
Date: Wed, 09 Dec 2026 05:28:43 +0000
Message-ID: <571141.rc4852029611@nixpkgs.nixlore.dev>
In-Reply-To: <571141.rc4851622983@nixpkgs.nixlore.dev>
References: <571141@nixpkgs.nixlore.dev> <571141.rc4851622983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571141#discussion_r4852029611
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
> @@ -278,6 +325,10 @@ lib.makeOverridable (
>  
>      makeFlags = [
>        "O=$(buildRoot)"
> +      "KBUILD_BUILD_TIMESTAMP=@$(SOURCE_DATE_EPOCH)"

This isn't new behavior, maybe it was a _no-op_ before. See L355.
It's almost certainly there for reproducibility.
