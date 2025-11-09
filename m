From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaup: fix broken darwin build
Date: Sun, 09 Nov 2025 15:33:46 +0000
Message-ID: <460081.r3440094341@nixpkgs.nixlore.dev>
In-Reply-To: <460081@nixpkgs.nixlore.dev>
References: <460081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460081#pullrequestreview-3440094341
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR fixes the build failure of the `yaup` package on macOS by addressing linker flag incompatibility. The GNU linker flag `--export-dynamic` is replaced with the macOS equivalent `-export_dynamic` during the patch phase, allowing the package to build successfully on Darwin platforms.

- Adds a `postPatch` phase to substitute the GNU linker flag with the macOS-compatible equivalent
- Removes the `broken = stdenv.hostPlatform.isDarwin` flag since the package now builds on macOS

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
