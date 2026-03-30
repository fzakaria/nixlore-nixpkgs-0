From: "vitorpavani" <vitorpavani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ctx7: init at 0.3.9
Date: Mon, 30 Mar 2026 09:42:36 +0000
Message-ID: <504942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504942
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Adds \`ctx7\` (version 0.3.9), a CLI tool for [Context7](https://context7.com) — manages AI coding skills and documentation context
- Source: [\`upstash/context7\`](https://github.com/upstash/context7) monorepo, \`packages/cli\` subdirectory
- Uses \`fetchPnpmDeps\` + \`pnpmConfigHook\` for the pnpm workspace
- Ships a patched \`tsup.config.ts\` alongside \`package.nix\` (see below)

## Why the patched `tsup.config.ts`

The upstream config has \`noExternal: []\`, which makes tsup treat all \`dependencies\` from \`package.json\` as external. The built \`dist/index.js\` then contains bare ESM imports:

\`\`\`js
import { Command } from "commander";
import pc from "picocolors";
\`\`\`

In Nix we only install \`dist/index.js\` into \`$out/bin/\` — there are no \`node_modules\` alongside it, so the binary crashes immediately with \`Cannot find package 'commander'\`.

The patched config fixes two things:

1. **\`noExternal: [/./]\`** — inlines all dependencies into the bundle. \`dist/index.js\` becomes a self-contained ~490 KB file with no \`node_modules\` needed at runtime. \`@inquirer/*\` packages remain external (they are already listed in the upstream \`external\` array).

2. **\`createRequire\` banner** — when tsup bundles CJS packages (like \`commander\`) into an ESM output, it wraps their \`require()\` calls in a shim that throws \`"Dynamic require of 'events' is not supported"\` because \`require\` is undefined in pure ESM. Adding \`import { createRequire } from 'module'; const require = createRequire(import.meta.url);\` to the banner defines a real \`require\` globally before any bundled code runs, so Node built-ins like \`events\` resolve correctly.

A separate file is used instead of \`substituteInPlace\` because the replacement string contains single quotes and newlines, which cannot be embedded in Nix's \`''...''\` indented strings (\`''\` is the string delimiter in Nix).

## Testing

\`\`\`
nix-build -A ctx7
result/bin/ctx7 --help
\`\`\`

---

#### Maintainers

@NixOS/nixpkgs-committers @r-ryantm

#### Things done

- [ ] Built on platform(s)
  - [x] \`x86_64-linux\`
  - [ ] \`aarch64-linux\`
  - [ ] \`x86_64-darwin\`
  - [ ] \`aarch64-darwin\`
- [x] For non-Linux: tested in VM(s)
- [x] Tested compilation of all packages that depend on this change
- [x] Tested execution of all new functionality
- [x] \`nixpkgs-review\` run done
- [x] Commits are well-structured

---
GitHub: https://github.com/NixOS/nixpkgs/pull/504942
base-commit: 9c0682be807e10c244aed4761f85453a27347dc9
