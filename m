From: "archie-judd" <archie-judd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.neotest: neotest cannot find treesitter parsers after treesitter master -> main update
Date: Sat, 21 Feb 2026 12:42:57 +0000
Message-ID: <479333.c3938724936@nixpkgs.nixlore.dev>
In-Reply-To: <479333@nixpkgs.nixlore.dev>
References: <479333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479333#issuecomment-3938724936
X-GitHub-Login: archie-judd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened a PR that fixes this here: https://github.com/nvim-neotest/neotest/pull/577

Should anyone want to apply my patched branch via an overlay, you can do so as follows:

```nix
[
  (final: prev: {
    vimPlugins = prev.vimPlugins.extend (f: p: {
      neotest = p.neotest.overrideAttrs {
        src = prev.fetchzip {
          url =
            "https://github.com/archie-judd/neotest/archive/c8dd7597bb4182c0547d188e1dd5f684a4f01852.zip";
          sha256 = "sha256-E/Heh+mAxvN5RaWqv1UJuHSA90c0evMKFkDD1BrpV7g=";
        };
      };
    });
  })
]
```
