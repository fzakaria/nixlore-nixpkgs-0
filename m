From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: fix <pkg>.overridePythonAttrs correctness regarding meta.problems.unsupportedPython
Date: Mon, 05 Oct 2026 22:26:46 +0000
Message-ID: <570621.c6004423436@nixpkgs.nixlore.dev>
In-Reply-To: <570621@nixpkgs.nixlore.dev>
References: <570621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570621#issuecomment-6004423436
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for reviewing.

Regarding the benchmark, GitHub's CI servers are currently not working.

Here is the report comparing the bottom of my feature branch and the tip of it:


| metric                                          |     mean_before |      mean_after |    mean_diff |   mean_pct_change |   p_value |   t_stat |
|-------------------------------------------------|-----------------|-----------------|--------------|-------------------|-----------|----------|
| time.cpu[^time.cpu]                             |         19.3984 |         19.5864 |       0.1879 |            1.5716 |    0.1724 |   1.4127 |
| time.gc[^time.gc]                               |          0.6583 |          0.6622 |       0.0040 |            0.4248 |    0.8253 |   0.2236 |
| time.gcFraction[^time.gcFraction]               |          0.0319 |          0.0313 |      -0.0006 |           -1.1408 |    0.5189 |  -0.6561 |
| gc.heapSize[^gc.heapSize]                       | 1624601693.0909 | 1629177297.4545 | 4575604.3636 |            0.1560 |    0.1103 |   1.6672 |
| gc.totalBytes[^gc.totalBytes]                   | 2740948381.0909 | 2745411477.8182 | 4463096.7273 |            0.1767 |    0.0000 |   6.0813 |
| envs.bytes[^envs.bytes]                         |  338282298.9091 |  338941750.1818 |  659451.2727 |            0.2164 |    0.0000 |   6.3303 |
| list.bytes[^list.bytes]                         |   50003250.1818 |   50108416.3636 |  105166.1818 |            0.2231 |    0.0000 |   5.8060 |
| sets.bytes[^sets.bytes]                         | 1203548503.2727 | 1206279683.6364 | 2731180.3636 |            0.2569 |    0.0000 |   6.6753 |
| symbols.bytes[^symbols.bytes]                   |    1578117.7273 |    1578168.3182 |      50.5909 |            0.0035 |    -      | 120.5868 |
| values.bytes[^values.bytes]                     |  537838424.7273 |  538583566.5455 |  745141.8182 |            0.1628 |    0.0000 |   6.1615 |
| envs.number[^envs.number]                       |   15229883.4091 |   15269380.1818 |   39496.7727 |            0.2996 |    0.0000 |   6.6525 |
| nrAvoided[^nrAvoided]                           |   20734923.1818 |   20781709.3182 |   46786.1364 |            0.2407 |    0.0000 |   6.4747 |
| nrExprs[^nrExprs]                               |    1518182.4545 |    1518301.5455 |     119.0909 |            0.0083 |    -      |  82.5378 |
| nrFunctionCalls[^nrFunctionCalls]               |   13119956.0909 |   13165879.9545 |   45923.8636 |            0.4081 |    0.0000 |   7.0666 |
| nrLookups[^nrLookups]                           |    7117393.3182 |    7128500.2727 |   11106.9545 |            0.1670 |    0.0000 |   5.2986 |
| nrOpUpdateValuesCopied[^nrOpUpdateValuesCopied] |   37022403.2273 |   37043560.2727 |   21157.0455 |            0.0710 |    0.0084 |   2.9109 |
| nrOpUpdates[^nrOpUpdates]                       |    3339230.4091 |    3340649.1818 |    1418.7727 |            0.0350 |    0.0424 |   2.1604 |
| nrPrimOpCalls[^nrPrimOpCalls]                   |    6774088.4545 |    6796445.5000 |   22357.0455 |            0.3669 |    0.0000 |   6.6322 |
| nrThunks[^nrThunks]                             |   20675806.9545 |   20712448.0455 |   36641.0909 |            0.2021 |    0.0000 |   6.1728 |
| sets.number[^sets.number]                       |    5148082.3636 |    5161184.0000 |   13101.6364 |            0.2735 |    0.0000 |   6.6140 |
| symbols.number[^symbols.number]                 |     122610.6364 |     122612.7727 |       2.1364 |            0.0018 |    -      |  28.5279 |
| values.number[^values.number]                   |   33614901.5455 |   33661472.9091 |   46571.3636 |            0.1628 |    0.0000 |   6.1615 |
| envs.elements[^envs.elements]                   |   27055403.9545 |   27098338.5909 |   42934.6364 |            0.1716 |    0.0000 |   6.0050 |
| list.concats[^list.concats]                     |    1160653.6818 |    1160984.0455 |     330.3636 |            0.0190 |    0.1077 |   1.6803 |
| list.elements[^list.elements]                   |    6250406.2727 |    6263552.0455 |   13145.7727 |            0.2231 |    0.0000 |   5.8060 |
| sets.elements[^sets.elements]                   |   67499657.9091 |   67650704.2273 |  151046.3182 |            0.2557 |    0.0000 |   6.6158 |
