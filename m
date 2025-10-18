From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghc{948,967,984,9102,9103,9121,9122}: backport patches for LLVM support
Date: Sat, 18 Oct 2025 22:50:25 +0000
Message-ID: <440774.rc2442663054@nixpkgs.nixlore.dev>
In-Reply-To: <440774.rc2442602274@nixpkgs.nixlore.dev>
References: <440774@nixpkgs.nixlore.dev> <440774.rc2442602274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440774#discussion_r2442663054
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-llvm-patches.nix b/pkgs/development/compilers/ghc/common-llvm-patches.nix
> @@ -0,0 +1,126 @@
> [...]
> +  ./ghc-9.4-llvm-fix-version-detection.patch
> +]
> +
> +++ lib.optionals (lib.versionOlder version "9.8") [
> +  (
> +    # The upstream backport of !13763 in 9.6.7 removed an unused import
> +    # that is required by the next series.
> +    if lib.versionOlder version "9.6" then null else ./ghc-9.6-llvm-restore-import.patch

Yeah, I switched it because this was the only `lib.optionals` with a dual condition – everything else is just a plain “version is older” – and we have some existing `if lib.versionOlder … then … else …` cases, including another one with `null`, so this seemed more consistent. But I’m ambivalent.
