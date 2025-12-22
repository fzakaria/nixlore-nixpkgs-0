From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: make it easier to override builtin plugins
Date: Mon, 22 Dec 2025 20:07:43 +0000
Message-ID: <471166.c3683986264@nixpkgs.nixlore.dev>
In-Reply-To: <471166@nixpkgs.nixlore.dev>
References: <471166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471166#issuecomment-3683986264
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar Thanks for the prompt! I added a couple of new `passthru.tests` attributes, and found a bug in my implementation! (I needed `lib.filterAttrs (_: p: p.builtin or false)` to handle missing attributes.)

Here's a usage example:

```nix
(beets.override {
  pluginOverrides = {
    my_special_plugin.builtin = true;
  };
}).overridePythonAttrs
  (prev: {
    postPatch = (prev.postPatch or "") + ''
      mkdir -p beetsplug/my_special_plugin
      touch beetsplug/my_special_plugin/__init__.py
    '';
  });
```

https://github.com/NixOS/nixpkgs/blob/379808b7dcdd0dbdf85b367401c126c11605ab9c/pkgs/development/python-modules/beets/default.nix#L498-L509

I also added an example of building `beets` with the `beetcamp` plugin enabled, which annoyingly requires a separate `overridePythonAttrs` to set `dontUsePythonCatchConflicts = true`, because `beetcamp` depends on `beets`, but the derivation hashes can't match:

https://github.com/9999years/nixpkgs/blob/185e8e16f746a975245c3aa904002d63c944f584/pkgs/development/python-modules/beets/default.nix#L481-L496
