From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Sun, 21 Dec 2025 15:33:34 +0000
Message-ID: <470774.c3678904719@nixpkgs.nixlore.dev>
In-Reply-To: <470774@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#issuecomment-3678904719
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out the download failures were a red herring (I still added the flag `--no-retry-all-errors`, since we do not need to retry on 404 errors; we are currently absuing `fetchurl`s `urls` mechanism to "select" a mirror from a list of candidates for the maven packages...)

The actual error is this:
```
2025-12-18T23:25:03.2848370Z error: Cannot build '/nix/store/cnc3pr9nfdi5d894afjac1zh4852ifhy-jps-bootstrap-repository.drv'.
2025-12-18T23:25:03.2849420Z        Reason: builder failed with exit code 1.
2025-12-18T23:25:03.2849869Z        Output paths:
2025-12-18T23:25:03.2850412Z          /nix/store/19rigv7qs7c1m2a8w1440ps7sd9l7ay7-jps-bootstrap-repository
2025-12-18T23:25:03.2851025Z        Last 6 log lines:
2025-12-18T23:25:03.2851888Z        > Buildfile: /nix/store/nihhv0i5i3ca24igdj2wz2hg1jc72b7f-source/platform/jps-bootstrap/jps-bootstrap-classpath.xml
2025-12-18T23:25:03.2853094Z        >
2025-12-18T23:25:03.2853362Z        > BUILD FAILED
2025-12-18T23:25:03.2854554Z        > /nix/store/nihhv0i5i3ca24igdj2wz2hg1jc72b7f-source/platform/jps-bootstrap/jps-bootstrap-classpath.xml:18: Directory /build/tmp creation was not successful for an unknown reason
2025-12-18T23:25:03.2855831Z        >
2025-12-18T23:25:03.2856130Z        > Total time: 0 seconds
2025-12-18T23:25:03.2856503Z        For full logs, run:
2025-12-18T23:25:03.2857128Z          nix log /nix/store/cnc3pr9nfdi5d894afjac1zh4852ifhy-jps-bootstrap-repository.drv
2025-12-18T23:25:03.3605738Z building '/nix/store/by013kvvjhrmld6lhbm1nfbv5lypc4gs-clion-2025.2.5.drv'...
2025-12-18T23:25:03.3610983Z error: Cannot build '/nix/store/bxrnfmdl1vakh93d3hz5y6q8j7jxinvb-jps-bootstrap-253.28294.336.drv'.
2025-12-18T23:25:03.3611968Z        Reason: 1 dependency failed.
2025-12-18T23:25:03.3612442Z        Output paths:
2025-12-18T23:25:03.3614181Z          /nix/store/sa8fjf34rs31980hlzh478zrjs217irq-jps-bootstrap-253.28294.336
2025-12-18T23:25:03.3617121Z error: Build failed due to failed dependency
```

The ant build step is here: https://github.com/JetBrains/intellij-community/blob/master/platform/jps-bootstrap/jps-bootstrap-classpath.xml#L18

I'm unfortunately not sure what this could mean. Maybe some incompatiblity in the GitHub Hosted Runners?
