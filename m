From: "helgeu" <helgeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64-darwin: dotnet-sdk 8.0.419 aborts in ICU during `dotnet --info` (breaks wrapped installCheck)
Date: Tue, 14 Apr 2026 06:03:07 +0000
Message-ID: <502224.c4241610070@nixpkgs.nixlore.dev>
In-Reply-To: <502224@nixpkgs.nixlore.dev>
References: <502224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502224#issuecomment-4241610070
X-GitHub-Login: helgeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed the fix from #506470 resolves this on macOS 26.4.1 (25E253), aarch64-darwin.

Applied the PR's changes to `darwin.ICU` (C++ symbol namespacing via `U_ICU_VERSION_SUFFIX _nix` + enabling symbol renaming) on top of current nixpkgs master. Built `dotnetCorePackages.sdk_10_0` from source — `dotnet --info` completes successfully, no more SIGABRT.

Before the fix, the crash also affects all .NET-based tools (e.g. `git-credential-manager` from the `git-credential-manager` package, which runs on dotnet runtime 8.0.25).
