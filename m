From: "Zorgosto" <Zorgosto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.155.1 -> 0.156.1
Date: Wed, 23 Sep 2026 01:27:07 +0000
Message-ID: <565991.c5787380432@nixpkgs.nixlore.dev>
In-Reply-To: <565991@nixpkgs.nixlore.dev>
References: <565991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565991#issuecomment-5787380432
X-GitHub-Login: Zorgosto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error seems to be another one of the recursion limit errors:
```
error: Cannot build '/nix/store/szgqyhzrhs7zc9zi2nlskl6whj5y34sy-codex-0.156.0.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/cyxjnr5fpzb9qn3ljph8vh4c14m4vz4c-codex-0.156.0
       Last 25 log lines:
       >    Compiling codex-code-mode-runtime v0.156.0 (/build/source/codex-rs/code-mode-runtime)
       >    Compiling codex-otel-trace-websocket v0.156.0 (/build/source/codex-rs/otel-trace-websocket)
       >    Compiling codex-code-mode-host v0.156.0 (/build/source/codex-rs/code-mode-host)
       >    Compiling codex-memories-write v0.156.0 (/build/source/codex-rs/memories/write)
       >    Compiling codex-app-server-transport v0.156.0 (/build/source/codex-rs/app-server-transport)
       >    Compiling codex-image-generation-extension v0.156.0 (/build/source/codex-rs/ext/image-generation)
       >    Compiling codex-goal-extension v0.156.0 (/build/source/codex-rs/ext/goal)
       >    Compiling codex-memories-extension v0.156.0 (/build/source/codex-rs/ext/memories)
       >    Compiling codex-chatgpt v0.156.0 (/build/source/codex-rs/chatgpt)
       >    Compiling codex-mcp-extension v0.156.0 (/build/source/codex-rs/ext/mcp)
       >    Compiling codex-guardian-v2 v0.156.0 (/build/source/codex-rs/ext/guardian-v2)
       >    Compiling codex-web-search-extension v0.156.0 (/build/source/codex-rs/ext/web-search)
       >    Compiling codex-agent-extension v0.156.0 (/build/source/codex-rs/ext/agent)
       >    Compiling codex-history-notes-extension v0.156.0 (/build/source/codex-rs/ext/history-notes)
       >    Compiling codex-queue-extension v0.156.0 (/build/source/codex-rs/ext/queue)
       >    Compiling codex-ollama v0.156.0 (/build/source/codex-rs/ollama)
       >    Compiling codex-lmstudio v0.156.0 (/build/source/codex-rs/lmstudio)
       >    Compiling codex-app-server-test-client v0.156.0 (/build/source/codex-rs/app-server-test-client)
       > error: queries overflow the depth limit!
       >   |
       >   = help: consider increasing the recursion limit by adding a `#![recursion_limit = "256"]` attribute to your crate (`codex_chatgpt`)
       >   = note: query depth increased by 130 when computing layout of `{async fn body of connectors::list_connectors()}`
       >
       > error: could not compile `codex-chatgpt` (lib) due to 1 previous error
       > warning: build failed, waiting for other jobs to finish...
```

With adding this 'sed' to postPatch I was able to build it.
```
postPatch = ''
    substituteInPlace Cargo.toml \
      --replace-fail 'lto = "thin"' "" \
      --replace-fail 'codegen-units = 4' ""

    sed -i '1i#![recursion_limit = "256"]' chatgpt/src/lib.rs
  '';
```
