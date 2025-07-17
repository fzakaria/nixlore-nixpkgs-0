From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ability to build a GraalVM native-image calling native libraries through FFM using Nix
Date: Thu, 17 Jul 2025 21:31:54 +0000
Message-ID: <426214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426214
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to be able to natively compile a Java command-line tool that uses a native library with the Java Foreign Function and Memory API (FFM, formerly code-named "Panama") that was [added in JDK 22](https://openjdk.org/jeps/454).

Unfortunately, this was not possible on aarch64 (see https://github.com/oracle/graal/issues/8113) until GraalVM 25 -- currently in Early Access release.

**Note:** the library can be compiled to bytecode using JDK 24, but must be _compiled natively_ using a `native-image` from GraalVM 25 to work correctly on aarch64 Darwin and Linux.


This is a _tracking issue_ for me (and others) to track what is required to make this happen.

The critical path is getting a GraalVM (either `graalvm-ce` or `graalvm-oracle`) into Nixpkgs. Typically, this won't happen until after JDK 25 is final, but could be done in separate repo/flake or maybe some kind of overlay as a preliminary step.

I will use this _tracking_ issue to track work related to getting GraalVM JDK 25 JDKs (both the `-oracle` and `-ce` versions) available in Nixpkgs and (where necessary) "out of tree".

**Update:** PR #430508 is probably all that is needed in Nixpkgs to meet the main requirement of this issue (i.e. a GraalVM 25 `native-image` tool.)

**Update 2:** PR #430508 is merged, but in order to build a native-image from a Gradle project, you need Gradle 9.1.0, so I'll keep this Issue open until PR #434086 (gradle_9: 9.0.0 -> 9.1.0) is finished and merged.  (I have not tried building a native-image with Maven. If you have, please post a comment.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/426214
