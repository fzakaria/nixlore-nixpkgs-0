From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jetbrains.*-oss: 2025.3 -> 2026.1
Date: Sun, 05 Apr 2026 17:24:58 +0000
Message-ID: <506152.c4189229498@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152#issuecomment-4189229498
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weirdly, I fail to download some of the dependencies when building:

```shell
$ nix build .#jetbrains.idea-oss
error: Cannot build '/nix/store/60s7wvhz23yznssli9p6bm1pkzqz614n-api-gateway-client-jvm-0.8.122.jar.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/0znspr4qh6ywnmwkrq0kbpppw0b2z1m2-api-gateway-client-jvm-0.8.122.jar
       Last 25 log lines:
       > trying https://cache-redirector.jetbrains.com/packages.jetbrains.team/maven/p/amper/amper/ai/grazie/api/api-gateway-client-jvm/0.8.122/api-gateway-client-jvm-0.8.122.jar
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       > 100    138 100    138   0      0    769      0                              0
       >   0      0   0      0   0      0      0      0           01:02              0
       > curl: (35) Recv failure: Connection reset by peer
       >
       > trying https://packages.jetbrains.team/maven/p/amper/amper/ai/grazie/api/api-gateway-client-jvm/0.8.122/api-gateway-client-jvm-0.8.122.jar
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       >
       > trying https://cache-redirector.jetbrains.com/packages.jetbrains.team/maven/p/kt/bootstrap/ai/grazie/api/api-gateway-client-jvm/0.8.122/api-gateway-client-jvm-0.8.122.jar
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       >
       > trying https://packages.jetbrains.team/maven/p/kt/bootstrap/ai/grazie/api/api-gateway-client-jvm/0.8.122/api-gateway-client-jvm-0.8.122.jar
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download api-gateway-client-jvm-0.8.122.jar from any mirror
       For full logs, run:
         nix log /nix/store/60s7wvhz23yznssli9p6bm1pkzqz614n-api-gateway-client-jvm-0.8.122.jar.drv
error (ignored): deleting cgroup "/sys/fs/cgroup/system.slice/nix-daemon.service/nix-build-uid-30015": Device or resource busy
error (ignored): deleting cgroup "/sys/fs/cgroup/system.slice/nix-daemon.service/nix-build-uid-30021": Device or resource busy
error (ignored): deleting cgroup "/sys/fs/cgroup/system.slice/nix-daemon.service/nix-build-uid-30019": Device or resource busy
error (ignored): deleting cgroup "/sys/fs/cgroup/system.slice/nix-daemon.service/nix-build-uid-30011": Device or resource busy
error (ignored): deleting cgroup "/sys/fs/cgroup/system.slice/nix-daemon.service/nix-build-uid-30010": Device or resource busy
error (ignored): deleting cgroup "/sys/fs/cgroup/system.slice/nix-daemon.service/nix-build-uid-30023": Device or resource busy
error (ignored): deleting cgroup "/sys/fs/cgroup/system.slice/nix-daemon.service/nix-build-uid-30016": Device or resource busy
error (ignored): deleting cgroup "/sys/fs/cgroup/system.slice/nix-daemon.service/nix-build-uid-30014": Device or resource busy
error (ignored): deleting cgroup "/sys/fs/cgroup/system.slice/nix-daemon.service/nix-build-uid-30022": Device or resource busy
error (ignored): deleting cgroup "/sys/fs/cgroup/system.slice/nix-daemon.service/nix-build-uid-30001": Device or resource busy
error (ignored): deleting cgroup "/sys/fs/cgroup/system.slice/nix-daemon.service/nix-build-uid-30018": Device or resource busy
error (ignored): deleting cgroup "/sys/fs/cgroup/system.slice/nix-daemon.service/nix-build-uid-30020": Device or resource busy
error (ignored): deleting cgroup "/sys/fs/cgroup/system.slice/nix-daemon.service/nix-build-uid-30002": Device or resource busy
error (ignored): deleting cgroup "/sys/fs/cgroup/system.slice/nix-daemon.service/nix-build-uid-30017": Device or resource busy
error (ignored): deleting cgroup "/sys/fs/cgroup/system.slice/nix-daemon.service/nix-build-uid-30012": Device or resource busy
error (ignored): deleting cgroup "/sys/fs/cgroup/system.slice/nix-daemon.service/nix-build-uid-30013": Device or resource busy
error: Cannot build '/nix/store/yp92pswcry57xh8kll49wsiabcsi59q3-intellij-deps.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4bhaj57likrvw3fc5n23v6fbmjbm43q9-intellij-deps
error (ignored): deleting cgroup "/sys/fs/cgroup/system.slice/nix-daemon.service/nix-build-uid-30012": Device or resource busy
error (ignored): deleting cgroup "/sys/fs/cgroup/system.slice/nix-daemon.service/nix-build-uid-30001": Device or resource busy
error (ignored): deleting cgroup "/sys/fs/cgroup/system.slice/nix-daemon.service/nix-build-uid-30010": Device or resource busy
error: Cannot build '/nix/store/qah078ivx2n66ilnwfn5msyf37b13ja5-idea-oss-2026.1.tar.gz.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xm22klgji931gbwmn5ja31ln9h4wrwx5-idea-oss-2026.1.tar.gz
error (ignored): deleting cgroup "/sys/fs/cgroup/system.slice/nix-daemon.service/nix-build-uid-30015": Device or resource busy
error (ignored): deleting cgroup "/sys/fs/cgroup/system.slice/nix-daemon.service/nix-build-uid-30016": Device or resource busy
error: Cannot build '/nix/store/77hkk7hawx4m42qm5h8kiy80mh13k5k6-idea-oss-2026.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ma0x4kg1m600ilcsm5ml3ir7ms9s5x64-idea-oss-2026.1
```
