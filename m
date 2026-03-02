From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs: remove AnchorJS dependency
Date: Mon, 02 Mar 2026 22:37:21 +0000
Message-ID: <494150.c3987357187@nixpkgs.nixlore.dev>
In-Reply-To: <494150@nixpkgs.nixlore.dev>
References: <494150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494150#issuecomment-3987357187
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for tackling this issue! I was also always annoyed about the long loading times of the manual, but never had the time to dig into it. So I'm very glad you did.

I ran a quick A/B benchmark with Selenium (Chromium + Firefox) for `nixpkgs-manual`, comparing `nixpkgs-unstable` (93178f6a00c22fcdee1c6f5f9ab92f2072072ea9) against this PR (2812e9dca4e5b131ef58f9525579006281adca8e). The output was served from localhost using Python's built-in webserver.

The speedups are substantial, while the size increase stays reasonable, especially once compressed. I haven’t reviewed the implementation changes in detail, but based on these numbers the trade-off looks very good.

### Size results (`nixpkgs-manual`)

| metric       | old                  | new                  | abs diff             | rel diff   |
|:-------------|:---------------------|:---------------------|:---------------------|:-----------|
| raw_bytes    | 6,475,864 (6.18 MiB) | 7,092,690 (6.76 MiB) | +616,826 (+0.59 MiB) | +9.52%     |
| gzip_bytes   | 1,507,445 (1.44 MiB) | 1,540,013 (1.47 MiB) | +32,568 (+0.03 MiB)  | +2.16%     |
| brotli_bytes | 1,167,587 (1.11 MiB) | 1,187,973 (1.13 MiB) | +20,386 (+0.02 MiB)  | +1.75%     |

### Files with changed size

| file                                  | old                  | new                  | abs diff             | rel diff   |
|:--------------------------------------|:---------------------|:---------------------|:---------------------|:-----------|
| share/doc/nixpkgs/anchor-use.js       | 604 (0.00 MiB)       | —                    | -604 (-0.00 MiB)     | -100.00%   |
| share/doc/nixpkgs/anchor.min.js       | 5,889 (0.01 MiB)     | —                    | -5,889 (-0.01 MiB)   | -100.00%   |
| share/doc/nixpkgs/index.html          | 2,729,382 (2.60 MiB) | 3,039,487 (2.90 MiB) | +310,105 (+0.30 MiB) | +11.36%    |
| share/doc/nixpkgs/manual.html         | 2,729,382 (2.60 MiB) | 3,039,487 (2.90 MiB) | +310,105 (+0.30 MiB) | +11.36%    |
| share/doc/nixpkgs/nixpkgs-manual.epub | 2,784 (0.00 MiB)     | 2,783 (0.00 MiB)     | -1 (-0.00 MiB)       | -0.04%     |
| share/doc/nixpkgs/release-notes.html  | 166,261 (0.16 MiB)   | 167,516 (0.16 MiB)   | +1,255 (+0.00 MiB)   | +0.75%     |
| share/doc/nixpkgs/style.css           | 8,055 (0.01 MiB)     | 9,910 (0.01 MiB)     | +1,855 (+0.00 MiB)   | +23.03%    |

### Timing results (Chromium)

| metric                | old                  | new                  | abs diff              | rel diff   |
|:----------------------|:---------------------|:---------------------|:----------------------|:-----------|
| fp_ms                 | 256.0 ms (0.26 s)    | 192.0 ms (0.19 s)    | -64.0 ms (-0.06 s)    | -25.00%    |
| fcp_ms                | 256.0 ms (0.26 s)    | 192.0 ms (0.19 s)    | -64.0 ms (-0.06 s)    | -25.00%    |
| dom_content_loaded_ms | 4,383.7 ms (4.38 s)  | 991.6 ms (0.99 s)    | -3,392.1 ms (-3.39 s) | -77.38%    |
| load_event_ms         | 5,627.6 ms (5.63 s)  | 2,141.7 ms (2.14 s)  | -3,485.9 ms (-3.49 s) | -61.94%    |
| resource_count        | 9                    | 7                    | -2                    | -22.22%    |
| transfer_bytes        | 3,578,764 (3.41 MiB) | 3,883,631 (3.70 MiB) | +304,867 (+0.29 MiB)  | +8.52%     |

### Timing results (Firefox)

| metric                | old                  | new                  | abs diff              | rel diff   |
|:----------------------|:---------------------|:---------------------|:----------------------|:-----------|
| fp_ms                 | —                    | —                    | —                     | —          |
| fcp_ms                | —                    | —                    | —                     | —          |
| dom_content_loaded_ms | 6,948.0 ms (6.95 s)  | 1,474.0 ms (1.47 s)  | -5,474.0 ms (-5.47 s) | -78.79%    |
| load_event_ms         | 8,149.0 ms (8.15 s)  | 2,263.0 ms (2.26 s)  | -5,886.0 ms (-5.89 s) | -72.23%    |
| resource_count        | 10                   | 8                    | -2                    | -20.00%    |
| transfer_bytes        | 3,745,325 (3.57 MiB) | 4,051,447 (3.86 MiB) | +306,122 (+0.29 MiB)  | +8.17%     |
