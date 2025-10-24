From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Fri, 24 Oct 2025 08:12:25 +0000
Message-ID: <452306.rc2459264299@nixpkgs.nixlore.dev>
In-Reply-To: <452306.rc2456192732@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.rc2456192732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r2459264299
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -819,6 +827,7 @@ stdenvNoCC.mkDerivation {
>            && !(cc.isROCm or false)
>            && !targetPlatform.isDarwin
>            && !targetPlatform.isAndroid
> +          && ((cc.langC or false) || (cc.langCC or false))

This conditional logic for  -nostdlibinc was inherited from @picostove's earlier work. I wasn't entirely certain of the original rationale for excluding GCC (or Darwin/ROCm), so I left if as-is. `monorepoSrc != null` and `libcxx ` likewise

Will remove.
