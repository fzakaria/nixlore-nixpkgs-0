From: "shahzadp" <shahzadp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnetCorePackages.fetchNupkg: Avalonia.X11 nuget package missing libxcursor in dotnetRuntimeDeps
Date: Tue, 17 Nov 2026 00:28:45 +0000
Message-ID: <577413.c6933770283@nixpkgs.nixlore.dev>
In-Reply-To: <577413@nixpkgs.nixlore.dev>
References: <577413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577413#issuecomment-6933770283
X-GitHub-Login: shahzadp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noting a branch-coverage gap now that #577560 is merged: this is fixed on `master` only. The `Avalonia.X11` override in `pkgs/build-support/dotnet/fetch-nupkg/overrides.nix` still does not propagate `libxcursor` on the supported release branches:

- `release-26.05`: the override adds `libice`, `libsm`, `libx11` only
- `release-25.11`: the override adds `libICE`, `libSM`, `libX11` only

As a result, apps built on those branches that use the `Avalonia.X11` NuGet package still fall back to the legacy X11 core cursor, and downstream packages still need to add `libXcursor` to their own `runtimeDeps` there (on `master` they no longer do).

The change is a one-line addition of `libxcursor` to that override, so if a backport to `release-26.05` is desired, it is small; leaving the decision to the dotnet/release maintainers since this is not a security fix.

Assisted-by: OpenCode (DeepSeek V4.1 Flash Free)
