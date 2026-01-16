From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockbench: 5.0.6 -> 5.0.7
Date: Fri, 16 Jan 2026 17:56:48 +0000
Message-ID: <480077.c3761171609@nixpkgs.nixlore.dev>
In-Reply-To: <480077@nixpkgs.nixlore.dev>
References: <480077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480077#issuecomment-3761171609
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be an issue with code signing on `aarch64-darwin`. On Linux the update work well tho :+1:
## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480077`
Commit: [`092075884ded636f298939d39e1b9868053f26fa`](https://github.com/NixOS/nixpkgs/commit/092075884ded636f298939d39e1b9868053f26fa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/092075884ded636f298939d39e1b9868053f26fa..pull/480077/head))
Merge: [`43be11c845f705855917f7d482a6af20ff418b12`](https://github.com/NixOS/nixpkgs/commit/43be11c845f705855917f7d482a6af20ff418b12)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/21075287008

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- blockbench

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- blockbench

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- blockbench

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- blockbench

---

Error logs: `aarch64-darwin`

blockbench
<pre>  • loaded configuration  file=package.json (&quot;build&quot; field)
  • writing effective config  file=dist-electron/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=38.7.1 arch=arm64 buildFromSource=false appDir=./
  • installing native dependencies  arch=arm64
  • completed installing native dependencies
  • packaging       platform=darwin arch=arm64 electron=38.7.1 appOutDir=dist-electron/mac-arm64
  • using custom unpacked Electron distribution  electronDist=electron-dist
  • copying unpacked Electron  source=/nix/build/nix-6212-1348466042/source/electron-dist/Electron.app destination=/nix/build/nix-6212-1348466042/source/dist-electron/mac-arm64/Electron.app
(node:7677) [DEP0190] DeprecationWarning: Passing args to a child process with shell option true can lead to security vulnerabilities, as the arguments are not escaped, only concatenated.
(Use `node --trace-deprecation ...` to show where the warning was created)
  • falling back to ad-hoc signature for macOS application code signing
  • signing         file=dist-electron/mac-arm64/Blockbench.app platform=darwin type=distribution identityName=- identityHash=none provisioningProfile=none
  • Above command failed, retrying 3 more times
  • Above command failed, retrying 3 more times
  • Above command failed, retrying 3 more times
  • Above command failed, retrying 3 more times
  ⨯ spawn codesign ENOENT  failedTask=build stackTrace=Error: spawn codesign ENOENT
    at Process.ChildProcess._handle.onexit (node:internal/child_process:286:19)
    at onErrorNT (node:internal/child_process:484:16)
    at processTicksAndRejections (node:internal/process/task_queues:89:21)</pre>
