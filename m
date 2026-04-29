From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv/check-meta: various performance cleanups
Date: Wed, 29 Apr 2026 10:32:05 +0000
Message-ID: <514492.rc3160267798@nixpkgs.nixlore.dev>
In-Reply-To: <514492.patch.32271580219a@nixpkgs.nixlore.dev>
References: <514492@nixpkgs.nixlore.dev> <514492.patch.32271580219a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514492#discussion_r3160267798
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -366,9 +366,16 @@ rec {
>      :::
>    */
>    availableOn =
> -    platform: pkg:
> -    ((!pkg ? meta.platforms) || any (platformMatch platform) pkg.meta.platforms)
> -    && all (elem: !platformMatch platform elem) (pkg.meta.badPlatforms or [ ]);
> +    platform:

The extra environment here is not necessary & just adds cost. The function could simply be:
```nix
  availableOn =
    platform:
    pkg:
    ((!pkg ? meta.platforms) || any (platformMatch platform) pkg.meta.platforms)
    && ((!pkg ? meta.badPlatforms) || !(any (platformMatch platform) pkg.meta.badPlatforms));
```

With almost identical performance numbers but slightly lower environment count:

- Yours
```json
{
  "cpuTime": 1.0079560279846191,
  "envs": {
    "bytes": 30827544,
    "elements": 2390414,
    "number": 1463029
  },
  "gc": {
    "cycles": 1,
    "heapSize": 402915328,
    "totalBytes": 310273312
  },
  "list": {
    "bytes": 3997696,
    "concats": 95196,
    "elements": 499712
  },
  "nrAvoided": 1872389,
  "nrExprs": 299602,
  "nrFunctionCalls": 1291570,
  "nrLookups": 846324,
  "nrOpUpdateValuesCopied": 6509781,
  "nrOpUpdates": 280532,
  "nrPrimOpCalls": 753873,
  "nrThunks": 2415089,
  "sets": {
    "bytes": 170891696,
    "elements": 10049999,
    "number": 420488
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 24,
    "Env": 8,
    "Value": 16
  },
  "symbols": {
    "bytes": 583097,
    "number": 56762
  },
  "time": {
    "cpu": 1.0079560279846191,
    "gc": 0.013000000000000001,
    "gcFraction": 0.012897388019984513
  },
  "values": {
    "bytes": 72130496,
    "number": 4508156
  }
}
```

- Mine
```json
{
  "cpuTime": 1.0039809942245483,
  "envs": {
    "bytes": 30827128,
    "elements": 2390388,
    "number": 1463003
  },
  "gc": {
    "cycles": 1,
    "heapSize": 402915328,
    "totalBytes": 310269216
  },
  "list": {
    "bytes": 3997696,
    "concats": 95196,
    "elements": 499712
  },
  "nrAvoided": 1872487,
  "nrExprs": 299601,
  "nrFunctionCalls": 1291668,
  "nrLookups": 846324,
  "nrOpUpdateValuesCopied": 6509781,
  "nrOpUpdates": 280532,
  "nrPrimOpCalls": 753873,
  "nrThunks": 2415063,
  "sets": {
    "bytes": 170891696,
    "elements": 10049999,
    "number": 420488
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 24,
    "Env": 8,
    "Value": 16
  },
  "symbols": {
    "bytes": 583079,
    "number": 56761
  },
  "time": {
    "cpu": 1.0039809942245483,
    "gc": 0.003,
    "gcFraction": 0.0029881043737457706
  },
  "values": {
    "bytes": 72128096,
    "number": 4508006
  }
}
```
