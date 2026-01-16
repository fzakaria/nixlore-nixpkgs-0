From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.beets: use fixed-point arguments
Date: Fri, 16 Jan 2026 18:51:21 +0000
Message-ID: <477084.r3672263580@nixpkgs.nixlore.dev>
In-Reply-To: <477084@nixpkgs.nixlore.dev>
References: <477084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477084#pullrequestreview-3672263580
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks like this keeps the `python3.pkgs.beets` hash unchanged, which is a good sign!

I'm a bit nervous about the API for overriding plugins: with this PR, it's still impossible to use the (documented) `pluginOverrides` argument to override builtin plugins, as well as a whole host of attributes under `passthru.plugins`:

```
nix-repl> python3.pkgs.beets.passthru.plugins
{
  all = { ... };
  base = { ... };
  builtins = { ... };
  disabled = { };
  disabledTestPaths = [ ];
  enabled = { ... };
  overrides = { };
  wrapperBins = [ ... ];
}
```

To me, `enabled`, `overrides`, and `all` seem like reasonable places to put a new plugin, and it's not clear how `base` and `builtins` differ ... I'm not sure what a good solution for cleaning these up would be.

Perhaps we can just have a single `passthru.plugins` attribute and remove the rest? Not sure.

Anyways, I think this PR is a solid improvement over the status quo, but I'd like to get the plugin override API cleaned up soon.

Reviewed-by: 9999years <9999years@users.noreply.github.com>
