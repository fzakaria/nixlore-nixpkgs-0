From: "DavSanchez" <DavSanchez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildEnv: cannot build any two haskellPackages
Date: Thu, 02 Apr 2026 16:40:07 +0000
Message-ID: <498023.c4179094291@nixpkgs.nixlore.dev>
In-Reply-To: <498023@nixpkgs.nixlore.dev>
References: <498023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498023#issuecomment-4179094291
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For my case I figured it out by leveraging the `cabal-install` and `haskell-language-server` from the top-level instead of the ones in `haskellPackages`, which I now assume expose the binaries only (can't verify right now, but will) and not libraries which were clashing and causing this issue.

I'm not sure if the tree-sitter grammar packages should behave the same as reported by @raj-magesh, I'm inclined to think that `buildEnv` is working as expected and the tree-sitter packages should be declared differently if they are to be used with it.

Closing this one. Sorry for the noise!
