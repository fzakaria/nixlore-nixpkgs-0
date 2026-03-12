From: "enzuru" <enzuru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] claude-code-acp: 0.16.1 -> 0.21.0, rename to claude-agent-acp
Date: Thu, 12 Mar 2026 19:44:26 +0000
Message-ID: <499357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499357
X-GitHub-Login: enzuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package has been renamed in order to comply with Anthropic's branding guidelines on third party package naming. Additionally, the following changes have been made:

Here's the full changelog from 0.16.1 → 0.21.0 as a single list:

- Security: bumped `qs` dependency from 6.14.1 to 6.14.2
- Fixed `/login` slash command not being excluded from the login command listing
- Fixed project path encoding to replace all non-alphanumeric characters
- Added access to Sonnet 4.6 (via claude-agent-sdk 0.2.45)
- Fixed image content from the Read tool not being converted to ACP format correctly
- Switched over to built-in Claude Code tools
- Added support for session config options
- Improved diff construction using edit tool response data
- Fixed terminal content being inadvertently overridden
- Added pre-built single-file executables (via Bun) for Linux, macOS, and Windows
- Added Windows ARM build support
- Fixed `disallowedTools` to merge with user-provided values instead of overwriting them
- Switched to history methods provided by the SDK
- Added ACP session usage tracking/reporting
- Exposed `parent_tool_use_id` for subagents
- Added `--cli` flag support for Node
- Fixed conversation history support
- Fixed concurrent prompt handling to avoid getting out of sync
- Added user settings respect for permission mode and model selection
- Fixed `max_tokens` stop reason being thrown as an internal error instead of surfaced properly
- Fixed missing `zod` dependency
- Fixed `loadSession` to throw `resourceNotFound` when session resume fails
- Improved error messages when the Claude Code process exits unexpectedly
- Added support for more notification types
- Only stores session on successful setup to avoid stale session state
- Added authentication adjustments for JetBrains integration
- Restored gateway auth check (inadvertently removed in 0.20.0)
- Fixed subprocess spawning to inherit `process.env` so environment variables are properly passed to the agent
- Fixed handling of the renamed Agent tool in `toolInfoFromToolUse`
- Fixed user message replay being skipped incorrectly
- Tool call titles now show project-relative paths instead of absolute paths
- Added `tools` array passthrough to control which built-in tools are available to the agent
- Updated to claude-agent-sdk 0.2.71

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/499357
base-commit: ec076e0d4c90cd0636d72246eefe303fdd78f9ac
