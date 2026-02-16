From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal-install: fix build when cross compiling
Date: Mon, 16 Feb 2026 18:51:03 +0000
Message-ID: <490936.rc2813693006@nixpkgs.nixlore.dev>
In-Reply-To: <490936.rc2811242410@nixpkgs.nixlore.dev>
References: <490936@nixpkgs.nixlore.dev> <490936.rc2811242410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490936#discussion_r2813693006
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -1942,7 +1943,7 @@ builtins.intersectAttrs super {
>      ++ old.buildTools or [ ];
>      postInstall = old.postInstall + ''
>        mkdir -p "$out/share/man/man1"
> -      "$out/bin/cabal" man --raw > "$out/share/man/man1/cabal.1"

Not sure, maybe @sternenseemann remembers? 
They seem to have the same output, as
`diff result-cabal-native/share/man/man1/cabal.1.gz result-cabal-cross/share/man/man1/cabal.1.gz` came out empty. 
I can't imagine a non-contrived scenario where they would differ. The only real concern I see is that build tool cabal might be a different version.
Tangent, but I think we might end up using this "run executable via emulator" logic quite a bit for those test suites which expect the executable in PATH
