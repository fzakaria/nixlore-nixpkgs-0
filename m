From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] buzz-desktop: init at 0.5.28
Date: Thu, 08 Oct 2026 13:10:45 +0000
Message-ID: <571723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571723
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on #577535 (`buzz-cli` -> 0.5.28) and #570552 (the Buzz packages, built at the same release; the app bundles their binaries). Until they merge, this PR also shows their commits; please review only the last one, `buzz-desktop: init at 0.5.28`.

Adds `buzz-desktop` 0.5.28, the [Buzz](https://github.com/block/buzz) desktop app (Tauri), built from source at the `desktop-v0.5.28` tag, for x86_64-linux, aarch64-linux and aarch64-darwin.

Continues #549345 by @sebfried, which they closed in favour of #569165 (closed since; superseded by this PR). Their two patches and their macOS signing recipe are included, credited below. The review points from #549345 are addressed: both platforms build from source, patches are fetched from upstream or kept as files with a comment on why, `disallowedReferences` instead of string checks.

**How it's built:**
- The frontend is built with pnpm inside the main derivation.
- The bundled sidecars (`buzz`, `buzz-acp`, `buzz-agent`, `buzz-backend-kubernetes`, `buzz-dev-mcp`, `git-credential-nostr`) are the packages from #570552: they build the workspace at the same desktop release, and the app takes its `src` and version from `buzz-cli` (like `mullvad-vpn` with `mullvad`), so they always match.
- App and sidecars live in `libexec/buzz-desktop/`, and `bin/` contains only the `buzz-desktop` wrapper, so nothing collides with the standalone `buzz-cli`, `buzz-agent`, etc.
- Speech recognition links nixpkgs' `sherpa-onnx` and `onnxruntime` (the crates' `shared` feature) instead of downloading prebuilt static archives.
- GStreamer includes `gst-plugins-bad`, which WebKit's MediaRecorder needs for voice notes (`uritranscodebin`).

**Compute sharing** (MeshLLM, upstream's `mesh-llm` feature) comes in a follow-up PR once Buzz and nixpkgs use the same MeshLLM release: mesh-llm (#571722) arrives with its next release, while Buzz still pins 0.76.2 and first needs a port to that release's new SDK API (block/buzz#8557). Until then this builds without it, like upstream's Intel macOS and Windows builds; everything else in Buzz works the same.

**Agent installs:** when installing an agent adapter, Buzz downloads Node.js from nodejs.org, which can't run on NixOS. Two upstream commits from block/buzz#7153 (fetched with `fetchpatch2`) add `BUZZ_NODE_BIN_DIR`, and the wrapper points it at nixpkgs' `nodejs_24` (the override accepts only Node.js 24).

**Updates:** `buzz-cli`'s `update.sh` (also this package's `updateScript`) moves all Buzz packages to the newest desktop release and refreshes this package's hashes.

**Smoke test:**
```
nix-build -A buzz-desktop && ./result/bin/buzz-desktop
```
**macOS:**
- The bundle's executable is a binary wrapper, so the environment (PATH with ffmpeg/git/bash, `BUZZ_NODE_BIN_DIR`) also applies when Buzz is started from Finder.
- The bundle is ad-hoc signed with rcodesign: the hardened runtime and upstream's `Entitlements.plist` on the app binary (after @sebfried's recipe in #549345), plain ad-hoc signatures on the wrapper and sidecars.
- Only built via nixpkgs-review-gha; not run on a Mac by me.

@sebfried, you have a Mac and wrote the signing recipe this follows: could you launch it once when you have a moment? Mainly whether it opens from Finder and asks for microphone and camera access. No rush.

Learned from other packaging, with thanks: @mulatta's buzz.nix (binary wrapper inside the bundle, install checks).

Co-maintainers are welcome.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- [ ] Ran `nixpkgs-review` on this PR.
- [ ] Tested basic functionality of all binary files.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.

*Prepared with Claude Code (claude-opus-5-5); the commits carry `Assisted-by:` trailers.*

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571723
base-commit: 86621d45826059b3b4e96742fb25bfe234e475d7
