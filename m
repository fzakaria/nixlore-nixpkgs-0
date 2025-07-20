From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services.github-runners: handle gho_ tokens
Date: Sun, 20 Jul 2025 22:36:47 +0000
Message-ID: <427029.r3036206114@nixpkgs.nixlore.dev>
In-Reply-To: <427029@nixpkgs.nixlore.dev>
References: <427029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427029#pullrequestreview-3036206114
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR enhances the NixOS GitHub runner service to properly handle OAuth access tokens (`gho_` prefix) in addition to the existing personal access tokens (`ghp_` prefix). The change introduces an explicit token type configuration option while maintaining backward compatibility through automatic detection.

- Relaxes token detection regex to support more GitHub token prefixes (including `gho_`)
- Adds a new `tokenType` option with explicit "access", "registration", and "auto" modes
- Refactors token handling logic from simple if-else to a more maintainable case statement

### Reviewed Changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 1 comment.

| File | Description |
| ---- | ----------- |
| nixos/modules/services/continuous-integration/github-runner/options.nix | Adds new `tokenType` configuration option with documentation |
| nixos/modules/services/continuous-integration/github-runner/service.nix | Updates token detection logic and implements case-based token type handling |
