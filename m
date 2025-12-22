From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Mon, 22 Dec 2025 22:53:15 +0000
Message-ID: <470774.c3684458254@nixpkgs.nixlore.dev>
In-Reply-To: <470774@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#issuecomment-3684458254
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even with the revert of #471851 this is still sporadically failing with:

```
2025-12-22T22:35:07.7079154Z error: Cannot build '/nix/store/d4gjyyb46yq5a0fp6z7wzv8y2xl8vhmn-kotlin-jps-plugin-classpath-2.2.20.jar.drv'.
2025-12-22T22:35:07.7080142Z        Reason: builder failed with exit code 1.
2025-12-22T22:35:07.7080549Z        Output paths:
2025-12-22T22:35:07.7081605Z          /nix/store/iwm24bmsjnryjx0wh8ygykci225zjc1h-kotlin-jps-plugin-classpath-2.2.20.jar
2025-12-22T22:35:07.7082605Z        Last 25 log lines:
2025-12-22T22:35:07.7082910Z        > Warning: left.
2025-12-22T22:35:07.7083313Z        > 100   138 100   138   0     0  1042     0  --:--:-- --:--:-- --:--:--  1045
2025-12-22T22:35:07.7083831Z        >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
2025-12-22T22:35:07.7084321Z        > curl: (22) The requested URL returned error: 404
2025-12-22T22:35:07.7084955Z        > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
2025-12-22T22:35:07.7085609Z        > 100   138 100   138   0     0  1062     0  --:--:-- --:--:-- --:--:--  1069
2025-12-22T22:35:07.7086097Z        >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
2025-12-22T22:35:07.7086567Z        > curl: (22) The requested URL returned error: 404
2025-12-22T22:35:07.7086973Z        >
2025-12-22T22:35:07.7088452Z        > trying https://packages.jetbrains.team/maven/p/ij/intellij-dependencies/org/jetbrains/kotlin/kotlin-jps-plugin-classpath/org/jetbrains/kotlin/kotlin-jps-plugin-classpath/2.2.20/kotlin-jps-plugin-classpath-2.2.20.jar
2025-12-22T22:35:07.7090174Z        >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
2025-12-22T22:35:07.7090774Z        >                                  Dload  Upload   Total   Spent    Left  Speed
2025-12-22T22:35:07.7091430Z        >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
2025-12-22T22:35:07.7092284Z        > curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
2025-12-22T22:35:07.7093101Z        > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
2025-12-22T22:35:07.7093716Z        >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
2025-12-22T22:35:07.7094178Z        > curl: (22) The requested URL returned error: 404
2025-12-22T22:35:07.7094760Z        > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
2025-12-22T22:35:07.7095296Z        > Warning: left.
2025-12-22T22:35:07.7095617Z        >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
2025-12-22T22:35:07.7096076Z        > curl: (22) The requested URL returned error: 404
2025-12-22T22:35:07.7096687Z        > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
2025-12-22T22:35:07.7097273Z        >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
2025-12-22T22:35:07.7097722Z        > curl: (22) The requested URL returned error: 404
2025-12-22T22:35:07.7098335Z        > error: cannot download kotlin-jps-plugin-classpath-2.2.20.jar from any mirror
2025-12-22T22:35:07.7098914Z        For full logs, run:
2025-12-22T22:35:07.7099635Z          nix log /nix/store/d4gjyyb46yq5a0fp6z7wzv8y2xl8vhmn-kotlin-jps-plugin-classpath-2.2.20.jar.drv
```

I have removed the revert and will just give it another go and hope that it's just GitHub that is having a bad day today.

Edit: Ohh I see my mistake now, `kotlin-jps-plugin-classpath` is not coming from the maven JSON file. I'll continue investigating.
