From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Fri, 03 Apr 2026 12:47:23 +0000
Message-ID: <485812.c4183339643@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-4183339643
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Oh, I almost forgot, there is one package I wanted to ask if it could be tested for this PR
> > animeko uses JBR, and the source repository uses Java 21.
> 
> Hi @pokon548, JBR will be upgraded to 25 soon. Do you want to test if the changes breaks anything in animeko?

Thanks for letting me know!

Unfortunately, by testing build with `nix-shell -p animeko -I nixpkgs=./jetbrains-jdk-25`, somehow newer JDK breaks `animeko` with the following logs:
```
FAILURE: Build failed with an exception.
 
 * What went wrong:
 25.0.2
 
 * Try:
 > Run with --scan to get full insights.
 > Get more help at https://help.gradle.org.
 
 * Exception is:
 java.lang.IllegalArgumentException: 25.0.2
 	at org.jetbrains.kotlin.com.intellij.util.lang.JavaVersion.parse(JavaVersion.java:307)
 	at org.jetbrains.kotlin.com.intellij.util.lang.JavaVersion.current(JavaVersion.java:176)
 	at org.jetbrains.kotlin.cli.jvm.modules.JavaVersionUtilsKt.isAtLeastJava9(javaVersionUtils.kt:11)
 	at org.jetbrains.kotlin.cli.jvm.modules.CoreJrtFileSystem.globalJrtFsCache$lambda$2(CoreJrtFileSystem.kt:83)
 	at org.jetbrains.kotlin.cli.jvm.modules.CoreJrtFileSystem.globalJrtFsCache$lambda$3(CoreJrtFileSystem.kt:74)
 	at org.jetbrains.kotlin.com.intellij.util.containers.ConcurrentFactoryMap$2.create(ConcurrentFactoryMap.java:174)
...
```

Probably `AGP` related toolchain does not support JDK > 21 for now. Maybe we should keep `21` version as a separate package for compatibility reason
