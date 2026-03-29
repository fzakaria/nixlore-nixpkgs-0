From: "Awakened-Redstone" <Awakened-Redstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Sun, 29 Mar 2026 13:01:30 +0000
Message-ID: <485812.c4150118433@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-4150118433
X-GitHub-Login: Awakened-Redstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that Idea 2025.3 is not very happy with this JBR version. I updated my JBR to match the PR and I am getting a JVM crash while starting the IDE. The crashes seem to be related to free and malloc, but the logs only mention the process was killed.
It's better to have more tests on this

zsh output
<pre>Fatal glibc error: malloc.c:4512 (_int_malloc): assertion failed: (unsigned long) (size) >= (unsigned long) (nb)
#
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGABRT (0x6) at pc=0x00007f9c71a9fdcc (sent by kill), pid=4264, tid=4316
#
# JRE version: OpenJDK Runtime Environment nix/JBR-25.0.2-b329.72-jcef (25.0.2+1) (build 25.0.2+1-b329.72)
# Java VM: OpenJDK 64-Bit Server VM nix/JBR-25.0.2-b329.72-jcef (25.0.2+1-b329.72, mixed mode, sharing, tiered, compressed oops, compressed class ptrs, g1 gc, linux-amd64)
# Problematic frame:
# C  [libc.so.6+0x9fdcc]zsh: killed     idea</pre>

Log file output
<pre>#
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGABRT (0x6) at pc=0x00007f50a1c9fdcc (sent by kill), pid=8247, tid=8287
#
# JRE version: OpenJDK Runtime Environment nix/JBR-25.0.2-b329.72-jcef (25.0.2+1) (build 25.0.2+1-b329.72)
# Java VM: OpenJDK 64-Bit Server VM nix/JBR-25.0.2-b329.72-jcef (25.0.2+1-b329.72, mixed mode, sharing, tiered, compressed oops, compressed class ptrs, g1 gc, linux-amd64)
# Problematic frame:
# C  [libc.so.6+0x9fdcc]  __pthread_kill_implementation+0x12c
#
# Core dump will be written. Default location: Core dumps may be processed with "/nix/store/cfvg8klz2815j2ifnv5r5q89vk4vcp2f-systemd/lib/systemd/systemd-coredump %P %u %g %s %t %c %h %d %F" (or dumping to /home/awakened/core.8247)
#
# If you would like to submit a bug report, please visit:
#   https://youtrack.jetbrains.com/issues/JBR
#</pre>
