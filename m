From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Remove extra merge operator in meta
Date: Fri, 01 Aug 2025 20:39:45 +0000
Message-ID: <430132.c3145715389@nixpkgs.nixlore.dev>
In-Reply-To: <430132@nixpkgs.nixlore.dev>
References: <430132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430132#issuecomment-3145715389
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version with `removeAttrs` (https://github.com/NixOS/nixpkgs/commit/9b7148ed187ba52d19cbe2c03ed95ad758dfc5b3) shows less obvious results:

| metric | mean_before | mean_after | mean_diff | mean_%_change | p_value | t_stat |
| - | - | - | - | - | - | - |
| cpuTime | 36.5088 | 36.7072 | 0.1984 | 0.7826 | 0.1592 | 1.4328 |
| envs.bytes | 715033255.2727 | 709286205.6364 | -5747049.6364 | -0.8353 | 0.0000 | -12.9357 |
| envs.elements | 52285609.2045 | 51977731.5455 | -307877.6591 | -0.6097 | 0.0000 | -12.9357 |
| envs.number | 37093547.7045 | 36683044.1591 | -410503.5455 | -1.1566 | 0.0000 | -12.9357 |
| gc.cycles | 10.0455 | 9.9773 | -0.0682 | -0.5519 | 0.0832 | -1.7738 |
| gc.heapSize | 3259296023.2727 | 3295138350.5455 | 35842327.2727 | 0.8550 | 0.0477 | 2.0379 |
| gc.totalBytes | 5857118407.2727 | 5827590268.3636 | -29528138.9091 | -0.5178 | 0.0000 | -12.4822 |
| list.bytes | 98129817.0909 | 98672152.3636 | 542335.2727 | 0.6094 | 0.0000 | 12.3237 |
| list.concats | 2116585.6818 | 2116585.6818 | - | - | - | - |
| list.elements | 12266227.1364 | 12334019.0455 | 67791.9091 | 0.6094 | 0.0000 | 12.3237 |
| nrAvoided | 40427910.9545 | 40425751.5909 | -2159.3636 | -0.0050 | 0.0000 | -9.3357 |
| nrExprs | 1735866.3409 | 1735872.3409 | 6.0000 | 0.0004 | - | inf |
| nrFunctionCalls | 33717152.7955 | 33306649.2500 | -410503.5455 | -1.2664 | 0.0000 | -12.9357 |
| nrLookups | 16954029.3182 | 16949711.4091 | -4317.9091 | -0.0245 | 0.0000 | -9.3381 |
| nrOpUpdateValuesCopied | 100960423.6364 | 99297336.2955 | -1663087.3409 | -1.7353 | 0.0000 | -12.7676 |
| nrOpUpdates | 4140731.1591 | 3832853.5000 | -307877.6591 | -7.4130 | 0.0000 | -12.9357 |
| nrPrimOpCalls | 18336841.4773 | 18129430.3409 | -207411.1364 | -1.1623 | 0.0000 | -12.8954 |
| nrThunks | 46048648.2955 | 45946131.2273 | -102517.0682 | -0.2324 | 0.0000 | -12.9093 |
| sets.bytes | 2243200672.7273 | 2227291651.2727 | -15909021.4545 | -0.7319 | 0.0000 | -12.0810 |
| sets.elements | 132180096.3182 | 131733906.5227 | -446189.7955 | -0.3330 | 0.0000 | -10.7500 |
| sets.number | 8019945.7273 | 7471821.6818 | -548124.0455 | -7.3960 | 0.0000 | -12.9389 |
| time.cpu | 36.5088 | 36.7072 | 0.1984 | 0.7826 | 0.1592 | 1.4328 |
| time.gc | 6.9330 | 6.9840 | 0.0510 | 1.7151 | 0.7303 | 0.3470 |
| time.gcFraction | 0.2089 | 0.2111 | 0.0022 | 0.8310 | 0.3301 | 0.9852 |
| values.bytes | 1566694455.2727 | 1559100704.1818 | -7593751.0909 | -0.5276 | 0.0000 | -12.8215 |
| values.number | 65278935.6364 | 64962529.3409 | -316406.2955 | -0.5276 | 0.0000 | -12.8215 |

All time metrics are worse, and we trade ~1 MiB of attrsets for ~0.5 MiB of lists.
