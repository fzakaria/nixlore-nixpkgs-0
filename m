From: "ningw42" <ningw42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.autodocsumm
Date: Sun, 01 Mar 2026 06:13:42 +0000
Message-ID: <493540.c3979235580@nixpkgs.nixlore.dev>
In-Reply-To: <493540@nixpkgs.nixlore.dev>
References: <493540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493540#issuecomment-3979235580
X-GitHub-Login: ningw42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone that needs a local workaround immediately, this mitigation (disclaimer: investigated and authored by Claude Code) works for me (at least the `beet` cli). Please review before applying to your nixfiles.

```nix
    # autodocsumm 0.2.14 is incompatible with sphinx 9.x (API breakage, not just
    # a version constraint). This breaks: autodocsumm -> sphinx-toolbox -> beets
    # doc/man outputs -> home-manager-generation.
    # Workaround: disable beets doc/man outputs entirely and strip all sphinx-related
    # nativeBuildInputs so they are never built. The beets CLI and --help still work;
    # only manpages and HTML docs are lost.
    # Remove this overlay once autodocsumm gains sphinx 9.x support upstream.
    beets = prev.beets.overridePythonAttrs (old: {
      outputs = [ "out" ];
      nativeBuildInputs =
        let
          isSphinxDep =
            dep:
            let
              name = dep.name or "";
            in
            prev.lib.hasInfix "sphinx" name || prev.lib.hasInfix "pydata-sphinx" name;
        in
        builtins.filter (dep: !isSphinxDep dep) old.nativeBuildInputs;
      # sphinxHook may still be sourced via propagated deps;
      # override its phases to no-ops
      postInstall = (old.postInstall or "") + ''
        buildSphinxPhase() { true; }
        installSphinxPhase() { true; }
      '';
    });
```
