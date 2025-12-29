From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: init at 0.1.67
Date: Mon, 29 Dec 2025 21:20:36 +0000
Message-ID: <475139.c3697568190@nixpkgs.nixlore.dev>
In-Reply-To: <475139@nixpkgs.nixlore.dev>
References: <475139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475139#issuecomment-3697568190
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not familiar with nix packaging. Will it include plugins/ in the same directory where the binary will reside? For other distributions we've followed this pattern: binary 'fresh' resides next to plugins/ and /usr/bin/fresh is just a symlink

Currently the layout looks like this:
```
❯ find result/
result/
result/bin
result/bin/fresh
result/share
result/share/fresh-editor
result/share/fresh-editor/plugins
result/share/fresh-editor/plugins/examples
```
The problem is that in the nix-store we wouldn't let users add plugins in this way, they would either also need to be packaged in nix and then combined in the nix expression like it is done with e.g. llm, so something like this:
```nix
    (pkgs-unstable.llm.withPlugins {
      # TODO isntal llm-lmstudio (needs packaging)
      # Use LLM to generate and execute commands in your shell <https://github.com/simonw/llm-cmd>
      llm-cmd = true;

      # AI-powered Git commands for the LLM CLI tool <https://github.com/OttoAllmendinger/llm-git>
      # llm-git = true;

      # Write and execute jq programs with the help of LLM <https://github.com/simonw/llm-jq>
      # llm-jq = true;

      # LLM fragment plugin to load a PDF as a sequence of images <https://github.com/simonw/llm-pdf-to-images>
      # llm-pdf-to-images = true;

      # LLM plugin for embeddings using sentence-transformers <https://github.com/simonw/llm-sentence-transformers>
      # llm-sentence-transformers = true;

      # Load LLM templates from GitHub repositories <https://github.com/simonw/llm-templates-github>
      # llm-templates-github = true;

      # LLM tools for running queries against SQLite <https://github.com/simonw/llm-tools-sqlite>
      # llm-tools-sqlite = true;

      # JavaScript execution as a tool for LLM <https://github.com/simonw/llm-tools-quickjs>
      # llm-tools-quickjs = true;

      # LLM plugin providing access to GitHub Copilot <https://github.com/jmdaly/llm-github-copilot>
      # always requests the model list for every command. Not sure I want that.
      # llm-github-copilot = true;

      # LLM plugin providing access to Ollama models using HTTP API <https://github.com/taketwo/llm-ollama>
      # always requests the model list for every command. Not sure I want that.
      # llm-ollama = true;
    })
```
If plugins need to be installed manually, they would probably have to go into `~/.config/fresh/...` or something like that.

To be fair, I haven't really thought about plugins much yet.
