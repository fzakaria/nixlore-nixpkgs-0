From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Tue, 03 Mar 2026 17:59:56 +0000
Message-ID: <496253.r3884237210@nixpkgs.nixlore.dev>
In-Reply-To: <496253@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253#pullrequestreview-3884237210
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I definitely share this PR's goal but I also see a duplication.

In my opinion ideally it would be nice to have a way in the already existing `helix` derivation to remove a subset of grammars and then define `helix-unwrapped` starting by `helix` and disabling all the grammars, in this case if someone wants an helix with just a few grammars it's still easy to get by just using `override`.

`helix-unwrapped` would look like this:

```nix
{
  helix
}: (helix.override {
  disabledGrammars = builtins.attrNames helix.tree-sitter-grammars;
}).overrideAttrs {
  pname = "helix-unwrapped";
 # ...
};
```

Notice that it's already possible to override `helix` by passing an overlay which overrides the grammars but (as far as I know) with overlays you cannot remove packages from the package set.

However if we don't want to (over?)complicate things I think we can get the same you propose in this PR with something easier like:
```nix
{
  helix
}: helix.overrideAttrs {
  pname = "helix-unwrapped";
  env.HELIX_DISABLE_AUTO_GRAMMAR_BUILD = "1";
  passthru = {};
}
```


> The wrapped helix package, which would allow users to configure or override the set of included grammars, can be discussed and designed separately in a future PR.

No problem, feel free to start a separate issue and tag me if you want.
