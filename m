From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Thu, 23 Oct 2025 17:15:14 +0000
Message-ID: <452306.rc2456192732@nixpkgs.nixlore.dev>
In-Reply-To: <452306.patch.6014579a9532@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.patch.6014579a9532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r2456192732
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -819,6 +827,7 @@ stdenvNoCC.mkDerivation {
>            && !(cc.isROCm or false)
>            && !targetPlatform.isDarwin
>            && !targetPlatform.isAndroid
> +          && ((cc.langC or false) || (cc.langCC or false))

Can you explain why this is necessary? We generally don’t want system libraries to be used regardless of the compiler.
