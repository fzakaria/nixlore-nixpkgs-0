From: "johnthreevolts" <johnthreevolts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update purpur to 26.3
Date: Thu, 05 Nov 2026 04:51:10 +0000
Message-ID: <581601.c6649993392@nixpkgs.nixlore.dev>
In-Reply-To: <581601@nixpkgs.nixlore.dev>
References: <581601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581601#issuecomment-6649993392
X-GitHub-Login: johnthreevolts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two issues with this update:

**1. Incorrect SHA-256 hash format**

The hash is hex-encoded despite using the SRI format.

The correct hash is:

```nix
sha256-H+/yOowGC1HYcygUpCnQ6x0M7NTcj5NMsrE538Tmnlc=
```

I verified this using `nix store prefetch-file` against Purpur 26.3 build 2655. The package also builds successfully from this PR branch with the corrected hash.

**2. Java version is too old**

Although the package builds, the Minecraft server fails to start with:

```text
Minecraft 26.1 and newer requires running the server with Java 25 or above.
```

The package currently uses `jre_headless`, which resolves to an older Java version.

The package should use Java 25 or newer, for example by replacing `jre_headless` with `jdk25_headless` in both the function arguments and the `makeWrapper` invocation.

**Verification status:**
- Corrected SHA-256 hash: verified.
- Package build with corrected hash: successful.
- Server startup with the existing Java dependency: failed.
- Server startup after switching to Java 25: works.

Both issues need to be addressed before this update can be considered working.
