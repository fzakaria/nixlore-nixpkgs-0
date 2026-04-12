From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfr: build from source
Date: Sun, 12 Apr 2026 20:51:01 +0000
Message-ID: <509333.c4232722134@nixpkgs.nixlore.dev>
In-Reply-To: <509333@nixpkgs.nixlore.dev>
References: <509333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509333#issuecomment-4232722134
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Genuinely wondering why the build failed for you @quantenzitrone  , but it seems more like a JVM race condition Bug than a problem with the package

```
maven-deps-cfr> Running phase: buildPhase
maven-deps-cfr> #
maven-deps-cfr> # A fatal error has been detected by the Java Runtime Environment:
maven-deps-cfr> #
maven-deps-cfr> #  SIGSEGV (0xb) at pc=0x00007ffff4def5c0, pid=15030, tid=15121
maven-deps-cfr> #
maven-deps-cfr> # JRE version: OpenJDK Runtime Environment (11.0.30) (build 11.0.30+0-adhoc..source)
maven-deps-cfr> # Java VM: OpenJDK 64-Bit Server VM (11.0.30+0-adhoc..source, mixed mode, tiered, compressed oops, g1 gc, linux-amd64)
maven-deps-cfr> # Problematic frame:
maven-deps-cfr> # V  [libjvm.so+0xdef5c0]  ObjectSynchronizer::inflate(Thread*, oopDesc*, ObjectSynchronizer::InflateCause)+0x320
```

There are several related Issues:
https://bugs.openjdk.org/browse/JDK-6649779
https://bugs.openjdk.org/browse/JDK-8324881

It should be safe to ignore
