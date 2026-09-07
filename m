From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] audacity: respect the Darwin deployment target
Date: Mon, 07 Sep 2026 12:26:10 +0000
Message-ID: <560876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560876
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Apply https://github.com/audacity/audacity/pull/12022 using commit-pinned `fetchpatch2` and pass `stdenv.hostPlatform.darwinMinVersion` explicitly. This keeps CMake and explicit linker minimums consistent with the compiler wrapper. Current nixpkgs defaults to macOS 14.0; overrides remain respected.

The upstream fix synchronizes normal and cached CMake targets and enforces the Apple Silicon minimum of macOS 11.0. The separate upstream SDK-version rendering workaround is preserved.

This remains separate from the Audacity 4 upgrade in #559623.

## Verification

Fetched patch applied to Audacity 3.7.9. Actual package flags selected 14.0 by default and 15.0 with an override for both architecture branches. Default/environment/explicit precedence and ARM64 minimum checks passed, including normal/cache consistency. Package evaluation and formatting passed. Native Darwin build/runtime verification remains outstanding.

## Automation disclosure

OpenAI Codex / GPT-6-astra assisted with investigation, implementation, upstream submission, validation, and PR text. Draft pending native verification and human review.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/560876
base-commit: aa88e342b757ea13a06cb6f7fc8c00a8e1d2bb64
