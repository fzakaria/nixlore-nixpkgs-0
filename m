From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: 2.330.0 -> 2.331.0
Date: Tue, 20 Jan 2026 10:53:54 +0000
Message-ID: <479150.r3681589142@nixpkgs.nixlore.dev>
In-Reply-To: <479150@nixpkgs.nixlore.dev>
References: <479150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479150#pullrequestreview-3681589142
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM:

- code changes look plausible
- no breaking changes in changelog
- successfully built on x86_64-linux
- successfully built on aarch64-darwin *with default sandboxing*.

With `sandbox = "relaxed";` tests fail on aarch64-darwin, but that is no unusual AFAIK:

```
Finished dotnetBuildHook
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Executing dotnetCheckHook
Test run for /nix/var/nix/builds/nix-7619-4056321622/src/src/Test/bin/Release/net8.0/osx-arm64/Test.dll (.NETCoreApp,Version=v8.0)
VSTest version 17.11.1 (arm64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.

Test Run Aborted.
```

Reviewed-by: osnyx <osnyx@users.noreply.github.com>
