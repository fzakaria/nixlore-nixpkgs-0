From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k9s: 0.50.7 -> 0.50.9
Date: Thu, 17 Jul 2025 17:11:14 +0000
Message-ID: <426146.c3084818676@nixpkgs.nixlore.dev>
In-Reply-To: <426146@nixpkgs.nixlore.dev>
References: <426146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426146#issuecomment-3084818676
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tests are failing:

```
--- FAIL: TestSwitchNS (0.00s)
    --- FAIL: TestSwitchNS/no-op (0.00s)
        interpreter_test.go:112:
                Error Trace:    /build/source/internal/view/cmd/interpreter_test.go:112
                Error:          Not equal:
                                expected: "pod blee"
                                actual  : "pod fred"

                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -pod blee
                                +pod fred
                Test:           TestSwitchNS/no-op
    --- FAIL: TestSwitchNS/no-ns (0.00s)
        interpreter_test.go:112:
                Error Trace:    /build/source/internal/view/cmd/interpreter_test.go:112
                Error:          Not equal:
                                expected: "pod blee"
                                actual  : "pod"

                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -pod blee
                                +pod
                Test:           TestSwitchNS/no-ns
    --- FAIL: TestSwitchNS/happy (0.00s)
        interpreter_test.go:112:
                Error Trace:    /build/source/internal/view/cmd/interpreter_test.go:112
                Error:          Not equal:
                                expected: "pod app=blee @zorg blee"
                                actual  : "pod app=blee @zorg fred"

                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -pod app=blee @zorg blee
                                +pod app=blee @zorg fred
                Test:           TestSwitchNS/happy
FAIL
FAIL    github.com/derailed/k9s/internal/view/cmd       0.012s
FAIL
```
