From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-sitter: make tree-sitter-grammars an overridable scope
Date: Tue, 30 Jun 2026 22:01:29 +0000
Message-ID: <537058.rc3502078802@nixpkgs.nixlore.dev>
In-Reply-To: <537058.patch.f88c48642903@nixpkgs.nixlore.dev>
References: <537058@nixpkgs.nixlore.dev> <537058.patch.f88c48642903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537058#discussion_r3502078802
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix

The problem is that `grammars` and `grammarScope` are not actually related here. If I were making it, I would only expose `grammar`, which would be a scope. 

Then you need to put a fix between `allGrammars` and `grammars` so that when `grammars` is overriden, `allGrammars` changes too. Currently it does not as you just make a copy of the unoveridden scope. 

The above is similar to how `python3Packges` and `typstPackages` works, just without `allGrammars`. 

Can alias `grammarsScope` to `grammars` so it's not a breaking change. 
```suggestion
passthru = {
inherit
buildGrammar
builtGrammars
withPlugins
allGrammars
;
```
