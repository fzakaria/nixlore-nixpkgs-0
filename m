From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Mon, 22 Dec 2025 20:43:24 +0000
Message-ID: <470774.c3684098420@nixpkgs.nixlore.dev>
In-Reply-To: <470774@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#issuecomment-3684098420
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright! It seems the issue was a hardcoded `/build` build path. I [added a commit](https://github.com/NixOS/nixpkgs/pull/470774/changes/6e7903a4f1ecb2f32405bd92c4abc73bf8216c3c) to use temp dirs for builds instead.

Now the build fails with this:
```
2025-12-22T20:24:42.2570263Z error: Cannot build '/nix/store/lc0lgqzpxvza77fdz5mbq6icy25vg0r6-kotlin-jps-plugin-classpath-2.2.20.jar.drv'.
2025-12-22T20:24:42.2571475Z        Reason: builder failed with exit code 1.
2025-12-22T20:24:42.2572011Z        Output paths:
2025-12-22T20:24:42.2572800Z          /nix/store/iwm24bmsjnryjx0wh8ygykci225zjc1h-kotlin-jps-plugin-classpath-2.2.20.jar
2025-12-22T20:24:42.2574010Z        Last 25 log lines:
2025-12-22T20:24:42.2574575Z        > Warning: left.
2025-12-22T20:24:42.2575034Z        > 100   138 100   138   0     0  1264     0  --:--:-- --:--:-- --:--:--  1266
2025-12-22T20:24:42.2575998Z        >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
2025-12-22T20:24:42.2576508Z        > curl: (22) The requested URL returned error: 404
2025-12-22T20:24:42.2577144Z        > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
2025-12-22T20:24:42.2577830Z        > 100   138 100   138   0     0  1702     0  --:--:-- --:--:-- --:--:--  1703
2025-12-22T20:24:42.2578388Z        >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
2025-12-22T20:24:42.2578871Z        > curl: (22) The requested URL returned error: 404
2025-12-22T20:24:42.2579284Z        >
2025-12-22T20:24:42.2580755Z        > trying https://packages.jetbrains.team/maven/p/ij/intellij-dependencies/org/jetbrains/kotlin/kotlin-jps-plugin-classpath/org/jetbrains/kotlin/kotlin-jps-plugin-classpath/2.2.20/kotlin-jps-plugin-classpath-2.2.20.jar
```

`org/jetbrains/kotlin/kotlin-jps-plugin-classpath/2.2.20/kotlin-jps-plugin-classpath-2.2.20.jar` can't be fetched from any repo anymore now. Sigh...

Edit: Probably due to https://github.com/NixOS/nixpkgs/pull/470774/changes/44d6a7f5ad96047646664e59c658cc6fff4cd9d8, will try to resolve otherwise I'll just remove this commit
