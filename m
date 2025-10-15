From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghc{948,967,984,9102,9103,9121,9122}: backport patches for LLVM support
Date: Wed, 15 Oct 2025 15:28:35 +0000
Message-ID: <440774.rc2433030907@nixpkgs.nixlore.dev>
In-Reply-To: <440774.rc2431673987@nixpkgs.nixlore.dev>
References: <440774@nixpkgs.nixlore.dev> <440774.rc2431673987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440774#discussion_r2433030907
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
> @@ -203,9 +203,4 @@ else
>            Also note that withLLVM has been renamed to useLLVM for consistency with
>            the GHC Nix expressions.'';
>      };
> -    pos = __curPos;

Intentional – I added it in ac290135eadb4616a188c7a034e4bd48d8aa4834 to work around the issues of `meta` inheritance, but I’m now reverting this to the previous state. Also, it doesn’t seem to actually change anything, so I suspect I might have messed up the workaround while rearranging stuff in that commit to begin with. Inheriting `meta` in `passthru` is probably weird and not good in general but since my change doesn’t seem to be doing any good anyway I’m just putting things back the way they were.
