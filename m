From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] minimal-bootstrap: Hook up with stdenv
Date: Mon, 02 Mar 2026 17:45:27 +0000
Message-ID: <479322.c3985916712@nixpkgs.nixlore.dev>
In-Reply-To: <479322@nixpkgs.nixlore.dev>
References: <479322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479322#issuecomment-3985916712
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've bisected, and this PR seems to have caused a meaningful regression in eval stats. These are the stats from before this PR for evaluating `pkgs.firefox`:

```json
{
  "cpuTime": 0.18691299855709076,
  "envs": {
    "bytes": 3404768,
    "elements": 237289,
    "number": 188307
  },
  "gc": {
    "cycles": 1,
    "heapSize": 402915328,
    "totalBytes": 40377200
  },
  "list": {
    "bytes": 491928,
    "concats": 2895,
    "elements": 61491
  },
  "nrAvoided": 210007,
  "nrExprs": 100441,
  "nrFunctionCalls": 176146,
  "nrLookups": 99160,
  "nrOpUpdateValuesCopied": 1046448,
  "nrOpUpdates": 13566,
  "nrPrimOpCalls": 87447,
  "nrThunks": 204223,
  "sets": {
    "bytes": 23685976,
    "elements": 1440982,
    "number": 26261
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 24,
    "Env": 8,
    "Value": 16
  },
  "symbols": {
    "bytes": 379841,
    "number": 40460
  },
  "time": {
    "cpu": 0.18691299855709076,
    "gc": 0.003,
    "gcFraction": 0.016050248100234074
  },
  "values": {
    "bytes": 9913600,
    "number": 619600
  }
}
```
And after:
```json
{
  "cpuTime": 0.23173899948596954,
  "envs": {
    "bytes": 4403392,
    "elements": 309401,
    "number": 241023
  },
  "gc": {
    "cycles": 1,
    "heapSize": 402915328,
    "totalBytes": 47616448
  },
  "list": {
    "bytes": 680344,
    "concats": 3408,
    "elements": 85043
  },
  "nrAvoided": 282334,
  "nrExprs": 111836,
  "nrFunctionCalls": 222780,
  "nrLookups": 131452,
  "nrOpUpdateValuesCopied": 1081021,
  "nrOpUpdates": 31391,
  "nrPrimOpCalls": 109830,
  "nrThunks": 266123,
  "sets": {
    "bytes": 25548440,
    "elements": 1521326,
    "number": 50301
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 24,
    "Env": 8,
    "Value": 16
  },
  "symbols": {
    "bytes": 381967,
    "number": 40657
  },
  "time": {
    "cpu": 0.23173899948596954,
    "gc": 0.003,
    "gcFraction": 0.012945598309539749
  },
  "values": {
    "bytes": 11084448,
    "number": 692778
  }
}
```

While I'm certainly a fan of minimal bootstrapping, I'd appreciate if some effort could be put in to minimize this regression. Anecdotally, this has caused an ~25% regression to the eval times of my personal package set, which I expect to be representative of the penalty at scale.
