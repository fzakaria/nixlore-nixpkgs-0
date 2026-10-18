From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tree-sitter: 0.26.11 -> 0.27.1
Date: Sun, 18 Oct 2026 00:21:54 +0000
Message-ID: <572638.r5560773393@nixpkgs.nixlore.dev>
In-Reply-To: <572638@nixpkgs.nixlore.dev>
References: <572638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572638#pullrequestreview-5560773393
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a blocker from my side, but some of the overridden packages you built (as mentioned in the description) would make for fine additions to `passthru.tests`,e.g.
```
  # and simply add tree-sitter to the argument on top
  passthru.tests = {
    tree-sitter-wasm = tree-sitter.override {
      wasmSupport = true;
    };
    tree-sitter-webui = tree-sitter.override {
      webUISupport = true;
    };
    # ...
  };
```
I'm not sure what combination makes the most sense here as I don't know tree-sitter enough, it's up to you really. Perhaps your wrapped neovim package from the description also makes sense in passthru.tests?
