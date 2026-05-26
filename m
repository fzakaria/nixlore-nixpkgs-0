From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: move hoogle docPackages into passthru
Date: Tue, 26 May 2026 13:34:14 +0000
Message-ID: <524444.c4544519664@nixpkgs.nixlore.dev>
In-Reply-To: <524444@nixpkgs.nixlore.dev>
References: <524444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524444#issuecomment-4544519664
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's inherited into the `mkDerivation` argument attrset here: https://github.com/michaelpj/nixpkgs/blob/cd6e23f4c724a65b08b4b6375202b0622bd2caf9/pkgs/development/haskell-modules/hoogle.nix#L57

I believe that means it will be added to the environment of the build. And this does seem to work for me!

But reading it the other way around: it sounds like we could also just drop it from the attrset if it's not used as a shell variable. That would also fix the problem!
