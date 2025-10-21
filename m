From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/by-name-overlay: remove optimization TODO
Date: Tue, 21 Oct 2025 09:47:14 +0000
Message-ID: <454148.c3425685813@nixpkgs.nixlore.dev>
In-Reply-To: <454148@nixpkgs.nixlore.dev>
References: <454148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454148#issuecomment-3425685813
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made the change and let CI test it. Here's the most relevant parts of the [result](https://github.com/NixOS/nixpkgs/actions/runs/18679636883?pr=454148#summary-53257827275):

## Updated values

| metric                            |     mean_before |      mean_after |    mean_diff |   mean_pct_change |   p_value |   t_stat |
|-----------------------------------|-----------------|-----------------|--------------|-------------------|-----------|----------|
| time.cpu               |         21.3440 |         20.8492 |      -0.4949 |           -2.3592 |    0.0000 |  -4.5243 |
| time.gc                |          2.3348 |          2.1687 |      -0.1661 |           -6.3794 |    0.0005 |  -3.7012 |
| time.gcFraction |          0.1090 |          0.1034 |      -0.0056 |           -4.3239 |    0.0133 |  -2.5653 |

I'd say we should do this.
