From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/18]_linux:_trivial_builder_clean=E2=80=90ups?=
Date: Wed, 09 Dec 2026 06:14:56 +0000
Message-ID: <571141.rc4852377058@nixpkgs.nixlore.dev>
In-Reply-To: <571141.rc4851622983@nixpkgs.nixlore.dev>
References: <571141@nixpkgs.nixlore.dev> <571141.rc4851622983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571141#discussion_r4852377058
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

Hmm, reading the commit itself sounds to me like there was an assumption that the kernel's Makefile runs `date` on `KBUILD_BUILD_TIMESTAMP`. Idk guess we'll need emily to clarify the intent behind the change. I don't think there's any reproducibility concerns given that a) `KBUILD_BUILD_TIMESTAMP` is the source date, which doesn't change unless `src` gets bumped, and b) locale stuff can be dealt with by setting `LC_ALL=C`.
