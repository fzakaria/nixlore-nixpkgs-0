From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: fix to allow overlay changes to affect queries packages
Date: Wed, 06 May 2026 16:39:06 +0000
Message-ID: <516929.c4390145660@nixpkgs.nixlore.dev>
In-Reply-To: <516929@nixpkgs.nixlore.dev>
References: <516929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516929#issuecomment-4390145660
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As figsoda suggested, we should probably drop `.src` here. I verified that `.withAllGrammars` stays the same without `.src`
```diff
          if [ -d "${self.nvim-treesitter}/runtime/queries/${language}" ]; then
            ln -s "${self.nvim-treesitter}/runtime/queries/${language}" "$out/queries/${language}"
```
(cannot leave this as a thread because GitHub...)

Verification
```nix
# linkfarm.nix
{
  pkgs ? import ./. { },
}:
with pkgs;
linkFarmFromDrvs "grammars" vimPlugins.nvim-treesitter.withAllGrammars.dependencies
```
```sh
$ nom-build linkfarm.nix
$ fd . result/ --type file --follow | sort | xargs sha256sum > hashes
$ # apply suggestion
$ nom-build linkfarm.nix
$ fd . result/ --type file --follow | sort | xargs sha256sum > hashes2
$ diff hashes hashes2
<no output>
```
