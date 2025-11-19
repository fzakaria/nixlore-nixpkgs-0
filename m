From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crush: 0.13.5 -> 0.17.0
Date: Wed, 19 Nov 2025 13:35:12 +0000
Message-ID: <459017.c3552749174@nixpkgs.nixlore.dev>
In-Reply-To: <459017@nixpkgs.nixlore.dev>
References: <459017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459017#issuecomment-3552749174
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds on x86_64-linux.

Fails on aarch64-darwin:

```
$ nix log /nix/store/gw9agdiql226w6jgr00f48nafrbfxjad-crush-0.17.0.drv
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/yzdcx1c7q7m69c7k92l5bib8d6n37hiz-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage .
Building subPackage ./internal/agent
Building subPackage ./internal/agent/prompt
Building subPackage ./internal/agent/tools
Building subPackage ./internal/agent/tools/mcp
Building subPackage ./internal/ansiext
Building subPackage ./internal/app
Building subPackage ./internal/cmd
Building subPackage ./internal/config
Building subPackage ./internal/csync
Building subPackage ./internal/db
Building subPackage ./internal/diff
Building subPackage ./internal/env
Building subPackage ./internal/event
Building subPackage ./internal/filepathext
Building subPackage ./internal/format
Building subPackage ./internal/fsext
Building subPackage ./internal/history
Building subPackage ./internal/home
Building subPackage ./internal/log
Building subPackage ./internal/lsp
...skipping...
Building subPackage ./internal/tui/components/dialogs/sessions
Building subPackage ./internal/tui/components/files
Building subPackage ./internal/tui/components/image
Building subPackage ./internal/tui/components/logo
Building subPackage ./internal/tui/components/lsp
Building subPackage ./internal/tui/components/mcp
Building subPackage ./internal/tui/exp/diffview
Building subPackage ./internal/tui/exp/list
Building subPackage ./internal/tui/highlight
Building subPackage ./internal/tui/page
Building subPackage ./internal/tui/page/chat
Building subPackage ./internal/tui/styles
Building subPackage ./internal/tui/util
Building subPackage ./internal/version
buildPhase completed in 43 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok      github.com/charmbracelet/crush/internal/agent   0.609s [no tests to run]
ok      github.com/charmbracelet/crush/internal/agent/tools     5.356s
ok      github.com/charmbracelet/crush/internal/cmd     0.592s
ok      github.com/charmbracelet/crush/internal/config  0.314s
ok      github.com/charmbracelet/crush/internal/csync   0.507s
ok      github.com/charmbracelet/crush/internal/env     0.283s
ok      github.com/charmbracelet/crush/internal/fsext   0.368s
ok      github.com/charmbracelet/crush/internal/home    0.318s
ok      github.com/charmbracelet/crush/internal/log     0.292s
ok      github.com/charmbracelet/crush/internal/lsp     5.337s
ok      github.com/charmbracelet/crush/internal/permission      0.283s
--- FAIL: TestBackgroundShellManager_Kill (0.00s)
    background_test.go:89: failed to kill background shell: background shell not found: 005
    background_test.go:100: expected shell to be done after kill
FAIL
FAIL    github.com/charmbracelet/crush/internal/shell   0.416s
FAIL
```
