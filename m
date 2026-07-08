From: "9p4" <9p4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steelix: refactor to wrap helix, fix missing themes and grammars
Date: Wed, 08 Jul 2026 20:44:03 +0000
Message-ID: <529840.c4919039278@nixpkgs.nixlore.dev>
In-Reply-To: <529840@nixpkgs.nixlore.dev>
References: <529840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529840#issuecomment-4919039278
X-GitHub-Login: 9p4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up using my own grammars.json and it works fine from there: https://git.ersei.net/nix-configs.git/tree/pkgs/steelix/grammars.json?raw=true

You'll need:

```nix
  grammarsOverlay ? (
    final: prev: {
      tree-sitter-beancount = prev.tree-sitter-beancount.override {
        excludeBrokenTreeSitterJson = false;
      };
      tree-sitter-qmljs = prev.tree-sitter-qmljs.overrideAttrs {
        dontCheckForBrokenSymlinks = true;
      };
      tree-sitter-strace = prev.tree-sitter-strace.override {
        excludeBrokenTreeSitterJson = false;
      };
      tree-sitter-tact = prev.tree-sitter-tact.override {
        excludeBrokenTreeSitterJson = false;
      };
      tree-sitter-tlaplus = prev.tree-sitter-tlaplus.override {
        dontPatch = true;
      };
      tree-sitter-vue = prev.tree-sitter-vue.override {
        excludeBrokenTreeSitterJson = false;
      };
      tree-sitter-wit = prev.tree-sitter-wit.override {
        excludeBrokenTreeSitterJson = false;
      };
    }
  ),
```
