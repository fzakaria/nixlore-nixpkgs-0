From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Thu, 23 Oct 2025 17:18:16 +0000
Message-ID: <452306.rc2456214065@nixpkgs.nixlore.dev>
In-Reply-To: <452306.patch.324f837bf1a8@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.patch.324f837bf1a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r2456214065
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/flang-rt/default.nix b/pkgs/development/compilers/llvm/common/flang-rt/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  version,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "flang-rt";
> +  inherit version;
> +
> +  src =
> +    if monorepoSrc != null then

I don’t think we need to handle the `monorepoSrc != null` case given that all pre‐monorepo LLVM versions have been removed.
