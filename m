From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Reapply "stdenv: Add CPE fields to meta"
Date: Mon, 01 Sep 2025 09:11:02 +0000
Message-ID: <439074.c3241542381@nixpkgs.nixlore.dev>
In-Reply-To: <439074@nixpkgs.nixlore.dev>
References: <439074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439074#issuecomment-3241542381
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the performance comparison between the old approach and the new one:

| metric | mean_before | mean_after | mean_diff | mean_%_change | p_value | t_stat |
| - | - | - | - | - | - | - |
| envs.bytes | 773000832.7273 | 773124234.9091 | 123402.1818 | 0.0182 | 0.0000 | 7.6144 |
| envs.elements | 57501262.8182 | 57508976.0000 | 7713.1818 | 0.0152 | 0.0000 | 7.6133 |
| envs.number | 39123841.2727 | 39131553.3636 | 7712.0909 | 0.0229 | 0.0000 | 7.6154 |
| gc.heapSize | 2898215656.7273 | 2890590021.8182 | -7625634.9091 | -0.2375 | 0.1762 | -1.4555 |
| gc.totalBytes | 4992288488.7273 | 4991888356.3636 | -400132.3636 | -0.0095 | 0.0001 | -6.1880 |
| list.bytes | 99379604.3636 | 99255051.6364 | -124552.7273 | -0.1640 | 0.0001 | -6.3162 |
| list.elements | 12422450.5455 | 12406881.4545 | -15569.0909 | -0.1640 | 0.0001 | -6.3162 |
| nrAvoided | 47293532.6364 | 47271846.9091 | -21685.7273 | -0.0547 | 0.0001 | -6.6385 |
| nrExprs | 1806066.0909 | 1806082.0909 | 16.0000 | 0.0010 | - | inf |
| nrFunctionCalls | 35081013.2727 | 35081566.4545 | 553.1818 | 0.0016 | 0.0003 | 5.4779 |
| nrLookups | 18419504.6364 | 18420242.1818 | 737.5455 | 0.0043 | 0.0067 | 3.4076 |
| nrOpUpdateValuesCopied | 98746514.4545 | 98739704.0909 | -6810.3636 | -0.0078 | 0.0000 | -7.1531 |
| nrOpUpdates | 3628500.0000 | 3628996.6364 | 496.6364 | 0.0132 | 0.0003 | 5.3353 |
| nrPrimOpCalls | 20697403.9091 | 20641017.0000 | -56386.9091 | -0.3190 | 0.0000 | -7.1727 |
| nrThunks | 49468843.7273 | 49469466.3636 | 622.6364 | 0.0013 | 0.0118 | 3.0716 |
| sets.bytes | 2341588157.0909 | 2341232168.7273 | -355988.3636 | -0.0183 | 0.0001 | -6.5781 |
| sets.elements | 137456535.4545 | 137433681.0000 | -22854.4545 | -0.0199 | 0.0001 | -6.7106 |
| sets.number | 8892724.3636 | 8893329.5455 | 605.1818 | 0.0070 | 0.0003 | 5.4113 |
| values.bytes | 1022322416.0000 | 1022332378.1818 | 9962.1818 | 0.0010 | 0.0118 | 3.0716 |
| values.number | 63895151.0000 | 63895773.6364 | 622.6364 | 0.0010 | 0.0118 | 3.0716 |

(only `x86_64-linux`, I've removed lines without diff and lines about time)
