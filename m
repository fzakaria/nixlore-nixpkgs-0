From: "Awakened-Redstone" <Awakened-Redstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Sun, 01 Feb 2026 17:00:05 +0000
Message-ID: <485812.c3831404743@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-3831404743
X-GitHub-Login: Awakened-Redstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is 2025.3 using 25? [JBR](https://github.com/JetBrains/JetBrainsRuntime?tab=readme-ov-file) says 2025.3 uses [25-b176.4](https://github.com/JetBrains/JetBrainsRuntime/releases/tag/jbr-release-25b176.4), which is not a released version. Shall we wait for 2026.1?

I'm a bit confused on the "which is not a released version" part, but in any way, as 2025.3 seem to be compatible with both JBR 25 and 21 (as JBR lists it under JDK 25 and JDK 21), I think it's safe to wait for 2026.1

2026.1 is planned to release in Spring, considering past releases, it should be around April

I did some searching and currently only 2026.1 is building with JBR 25 bundled for runtime.

## Extra details
Yeah, I went a bit far when looking into this, below there is more detailed details on the build and runtime JDK version used on [Jetbrains/intellij-community](https://github.com/JetBrains/intellij-community)

It does seem that Jetbrains likes to play safe and stay on a known stable version for building the platform for a long time, as they only moved to building on top of JBR 21 [6 months ago](https://github.com/JetBrains/intellij-community/commit/6d32156bd8e835864f16c9f58129195c5da31167).

As for runtime, from a quick look from the provided `.tar.gz` builds for IntelliJ IDEA, only 2026.1 is coming bundled with JBR 25. There is a release note for [2025.3.3 Preview](https://youtrack.jetbrains.com/articles/IDEA-A-2100662612/IntelliJ-IDEA-2025.3.3-Preview-253.30387.90-build-Release-Notes), but I don't expect them to change the JBR version on a minor patch

| IDE Version  | Bundled JBR with JCEF | Build source                                                                                             |
|--------------|-----------------------|----------------------------------------------------------------------------------------------------------|
| 2026.1 EAP 2 | 25.0.1+8-b285.56      | [YouTrack](https://youtrack.jetbrains.com/articles/IDEA-A-2100662608/IntelliJ-IDEA-2026.1-Latest-Builds) |
| 2025.3.2     | 21.0.9+10-b1163.94    | [Github](https://github.com/JetBrains/intellij-community/releases/tag/idea%2F2025.3.2)                   |
| 2025.3       | 21.0.8+9-b1163.69    | [Github](https://github.com/JetBrains/intellij-community/releases/tag/idea%2F2025.3)                     |

We can follow https://github.com/JetBrains/intellij-community/blob/master/build/dependencies/dependencies.properties for the JBR version used at runtime on each tree

I ran `--contains` on [1483985ce7d3a73e687a3e2288460277514e74fa](https://github.com/JetBrains/intellij-community/commit/1483985ce7d3a73e687a3e2288460277514e74fa) for tags and branches and got the following
`git tag --contains $commit`:
-  idea/2026.1-eap-1
-  pycharm/null

`git branch -r --contains $commit`:
-  origin/261.17801
-  origin/261.19799
-  origin/HEAD -> origin/master
-  origin/kt-master
-  origin/master
-  origin/public/dmitriy.panov/IJI-3463-IJI-3499
-  origin/public/dmpanov/allworknoplay
-  origin/sh/my-branch
