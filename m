From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minizinc: can't load highs
Date: Tue, 22 Sep 2026 12:00:56 +0000
Message-ID: <565821.c5776096862@nixpkgs.nixlore.dev>
In-Reply-To: <565821@nixpkgs.nixlore.dev>
References: <565821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565821#issuecomment-5776096862
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the workaround, it does work this way. Note that similar errors are produced for all solvers but Coin-bc and gecode. cplex and gurobi are certainly expected to fail since they are proprietary and must be installed separetely, but highs/scip/xpress should be included I guess:
```
❯ minizinc --solver "COIN-BC" /tmp/min.mzn
x = 3;
y = 3;
----------
❯ minizinc --solver "CPLEX" /tmp/min.mzn
Error: error: cannot load cplex dll, specify --cplex-dll
❯ minizinc --solver "gurobi" /tmp/min.mzn
Error: error: cannot load gurobi dll, specify --gurobi-dll
❯ minizinc --solver "HiGHS" /tmp/min.mzn
Error: plugin loading error: Failed to load plugin. Tried /nix/store/b2akn1c6jjl5y4s43cd1rsn7wfjjm4ds-minizinc-2.9.7/bin/../lib/libhighs.so, libhighs
❯ minizinc --solver "SCIP" /tmp/min.mzn
Error: plugin loading error: Failed to load plugin. Tried libscip, /home/linuxbrew/.linuxbrew/lib/libscip.so, /opt/homebrew/lib/libscip.dylib
❯ minizinc --solver "Xpress" /tmp/min.mzn
Error: plugin loading error: Failed to load plugin. Tried libxprs, /opt/xpressmp/lib/libxprs.so
❯ minizinc --solver "gecode" /tmp/min.mzn
x = 2;
y = 1;
----------
```
