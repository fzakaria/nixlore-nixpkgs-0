From: "edenreich" <edenreich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] infer: init at 0.105.0
Date: Sat, 25 Apr 2026 17:59:16 +0000
Message-ID: <513418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513418
X-GitHub-Login: edenreich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Description of changes

Adds `infer` - the [Inference Gateway CLI](https://github.com/inference-gateway/cli), a command-line tool for managing AI model interactions. It provides interactive chat, autonomous agent execution, and tool integration for LLMs, with support for the MCP and A2A protocols, computer use for GUI automation, and a Telegram-bot transport for remote-controlling the agent from chat.

Also adds the package author (myself) as a maintainer.

#### Things done

- [x] Built on x86_64-linux (verified via Hydra equivalent: \`nix-build -A infer\` from the nixpkgs checkout)
- [x] Built on aarch64-darwin (local)
- [x] \`./result/bin/infer version\` and \`--help\` succeed
- [x] \`nixfmt --check pkgs/by-name/in/infer/package.nix\` passes
- [x] \`statix check pkgs/by-name/in/infer/\` passes
- [x] Meta evaluates: description, license, maintainers, mainProgram, platforms all resolve
- [x] Author listed in \`meta.maintainers\` and \`maintainer-list.nix\`

#### Notes for reviewers

- The package depends on a SwiftUI helper app (\`ComputerUse.app\`) that's compiled from sources in the upstream tarball at build time on darwin. This is gated behind \`stdenv.hostPlatform.isDarwin\` and uses the same \`build.sh\` the upstream release workflow runs.
- \`proxyVendor = true\` is required because \`robotgo\`'s CGO references C headers (e.g. \`screen/goScreen.h\`) in module subpackages that \`go mod vendor\` strips when no Go code imports them directly. Documented inline.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/513418
base-commit: 88b39cd64f8382de72256d3d4a6e0807fdb82cb0
