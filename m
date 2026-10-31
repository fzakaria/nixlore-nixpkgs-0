From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gradle_(8|9): `aarch64-darwin` packages that depend on gradle fail to build
Date: Sat, 31 Oct 2026 20:44:34 +0000
Message-ID: <581487.c6548899958@nixpkgs.nixlore.dev>
In-Reply-To: <581487@nixpkgs.nixlore.dev>
References: <581487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581487#issuecomment-6548899958
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alternative/more elegant solution: default to IPv4 in order to match existing sandbox filter. Avoid need to define custom sandbox profile.

```
env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
  JAVA_TOOL_OPTIONS = "-Djava.net.preferIPv4Stack=true";
};

```

Explained in more detail here:
* https://github.com/NixOS/nixpkgs/commit/e1c6a14f9b09e7ce5276b24dd644eadfd3da05a9
* https://github.com/anthropics/sandbox-runtime/blob/bcad38810efcc2b7342bbc6ec26d15b7bbbabcfb/src/sandbox/macos-sandbox-utils.ts#L1098-L1115

credit: @booxter
