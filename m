From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.linkedLists: init
Date: Sun, 16 Nov 2025 00:34:13 +0000
Message-ID: <452088.c3537190396@nixpkgs.nixlore.dev>
In-Reply-To: <452088@nixpkgs.nixlore.dev>
References: <452088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452088#issuecomment-3537190396
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an aside, have you considered adding a tree-fold to `lib` (similar to the definitions for `foldl` and `foldr`)? For example,

```nix
foldt =
  op: nul: list:
  let
    # Fold over range [lo, lo+count)
    foldRange =
      lo: count:
      if count == 0 then
        nul
      else if count == 1 then
        elemAt list lo
      else
        # If the count is even, count/2 and (count+1)/2 sum back to count (due to integer division truncating the latter).
        # If the count is odd, count/2 and (count+1)/2 sum back to count (due to integer division truncating the former).
        # Computing them here avoids creating environment variables for them.
        op
          (foldRange lo (count / 2))
          (foldRange (lo + count / 2) ((count + 1) / 2));
  in
  foldRange 0 (length list);
```

With that, I was able to compute

```nix
length (foldt (a: b: a ++ b) [ ] (genList (n: genList (_: 0) n) 16000))
```

where `lib.foldl` and `lib.foldr` would consume lots of memory or have many, many GC cycles.
