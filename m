From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fx: 39.0.2 -> 39.0.4
Date: Mon, 01 Sep 2025 20:54:34 +0000
Message-ID: <439304.r3174476291@nixpkgs.nixlore.dev>
In-Reply-To: <439304@nixpkgs.nixlore.dev>
References: <439304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439304#pullrequestreview-3174476291
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Approved automatically following the successful run of `nixpkgs-review`.

---

Though, the build failed for me at first

```
fx> Running phase: checkPhase
fx> Search Performance Results:
fx>   First search (miss): 40.368µs
fx>   Cached search (hit): 4.33µs
fx>   Second search (miss): 25.632µs
fx>   Second cached (hit): 3.772µs
fx>   Cache speedup: 9.3x
fx> --- FAIL: TestSearchCaching (0.00s)
fx>     search_test.go:476: 
fx>             Error Trace:    /build/source/search_test.go:476
fx>             Error:          "4.33µs" is not less than "4.036µs"
fx>             Test:           TestSearchCaching
fx>             Messages:       Cached search should be at least 10x faster
```

Should we maybe exclude the performance tests? Because they can make the package fail to build when coinciding with a load spike on the builder.

Reviewed-by: SandaruKasa <SandaruKasa@users.noreply.github.com>
