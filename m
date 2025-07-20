From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages312.mcp: 1.9.4 -> 1.12.0
Date: Sun, 20 Jul 2025 20:45:52 +0000
Message-ID: <427011.r3036175160@nixpkgs.nixlore.dev>
In-Reply-To: <427011@nixpkgs.nixlore.dev>
References: <427011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427011#pullrequestreview-3036175160
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR updates the Python package `mcp` (Model Context Protocol) from version 1.9.4 to 1.12.0, incorporating new dependencies and simplifying test configuration.

- Updates version from 1.9.4 to 1.12.0 with corresponding hash update
- Adds new dependencies: `jsonschema` and `dirty-equals` for runtime and testing respectively
- Simplifies test configuration by removing pytest flags and consolidating disabled tests

Comments suppressed due to low confidence (2)
**pkgs/development/python-modules/mcp/default.nix:3**
* The removal of `stdenv` import should be verified against its usage in the Darwin-specific disabled tests that were also removed. Ensure `stdenv.hostPlatform.isDarwin` is not referenced elsewhere in the file.
```
  buildPythonPackage,
```
**pkgs/development/python-modules/mcp/default.nix:107**
* The new disabled test `test_lifespan_cleanup_executed` suggests potential issues with cleanup functionality. Consider investigating if this represents a regression or environment-specific issue that should be addressed rather than permanently disabled.
```
    "test_lifespan_cleanup_executed"
```
