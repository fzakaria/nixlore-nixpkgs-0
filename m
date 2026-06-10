From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `concatMapAttrs` is a bad and slow function
Date: Wed, 10 Jun 2026 16:45:11 +0000
Message-ID: <528515.c4672354384@nixpkgs.nixlore.dev>
In-Reply-To: <528515@nixpkgs.nixlore.dev>
References: <528515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528515#issuecomment-4672354384
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some more benchmarking, trying to find both:
- the fastest version that didn't break compat
- the fastest version if we allow breaking compat

Benchmarking code
```nix
let
  inherit (builtins)
    attrNames
    attrValues
    concatMap
    concatLists
    foldl'
    genList
    listToAttrs
    mapAttrs
    elemAt
    length
    ;
  mergeAttrs = a: b: a // b;

  benchmark = listToAttrs (
    genList (n: {
      name = toString n;
      value = n;
    }) 250000
  );

  mergeAttrsList =
    list:
    let
      binaryMerge =
        start: end:
        if end - start >= 2 then
          binaryMerge start (start + (end - start) / 2) // binaryMerge (start + (end - start) / 2) end
        else
          elemAt list start;
    in
    if list == [ ] then
      { }
    else
      binaryMerge 0 (length list);

  # mergeAttrsList with optimizations from https://github.com/NixOS/nixpkgs/pull/528677
  mergeAttrsList' =
    list:
    let
      binaryMerge =
        start: end:
        if end - start == 1 then
          elemAt list start
        else
          binaryMerge start ((start + end) / 2) // binaryMerge ((start + end) / 2) end;
    in
    if list == [ ] then
      { }
    else
      binaryMerge 0 (length list);

  functions = {
    current = f: v: foldl' mergeAttrs { } (attrValues (mapAttrs f v));

    logarithmic-base = f: v: mergeAttrsList (attrValues (mapAttrs f v));
    logarithmic-optimized = f: v: mergeAttrsList' (attrValues (mapAttrs f v));

    no-merge-base =
      f: v:
      listToAttrs (
        concatMap (name: attrValues (mapAttrs (name: value: { inherit name value; }) (f name v.${name}))) (
          attrNames v
        )
      );

    no-merge-save-memory =
      f: v:
      listToAttrs (
        concatMap (
          name:
          let
            res = f name v.${name};
          in
          map (name: {
            inherit name;
            value = res.${name};
          }) (attrNames res)
        ) (attrNames v)
      );

    no-merge-waste-memory =
      f: v:
      listToAttrs (
        concatLists (
          attrValues (
            mapAttrs (
              name: value: attrValues (mapAttrs (name: value: { inherit name value; }) (f name value))
            ) v
          )
        )
      );

    no-merge-new-api = f: v: listToAttrs (concatMap (name: f name v.${name}) (attrNames v));

    no-merge-new-api-waste-memory = f: v: listToAttrs (concatLists (attrValues (mapAttrs f v)));
  };
in
{
  current = functions.current (name: value: {
    "${name}-1" = value + 1;
    "${name}-2" = value + 2;
  }) benchmark;

  logarithmic-base = functions.logarithmic-base (name: value: {
    "${name}-1" = value + 1;
    "${name}-2" = value + 2;
  }) benchmark;
  logarithmic-optimized = functions.logarithmic-optimized (name: value: {
    "${name}-1" = value + 1;
    "${name}-2" = value + 2;
  }) benchmark;

  no-merge-base = functions.no-merge-base (name: value: {
    "${name}-1" = value + 1;
    "${name}-2" = value + 2;
  }) benchmark;

  no-merge-save-memory = functions.no-merge-save-memory (name: value: {
    "${name}-1" = value + 1;
    "${name}-2" = value + 2;
  }) benchmark;

  no-merge-waste-memory = functions.no-merge-waste-memory (name: value: {
    "${name}-1" = value + 1;
    "${name}-2" = value + 2;
  }) benchmark;

  no-merge-new-api = functions.no-merge-new-api (name: value: [
    {
      name = "${name}-1";
      value = value + 1;
    }
    {
      name = "${name}-2";
      value = value + 2;
    }
  ]) benchmark;

  no-merge-new-api-waste-memory = functions.no-merge-new-api-waste-memory (name: value: [
    {
      name = "${name}-1";
      value = value + 1;
    }
    {
      name = "${name}-2";
      value = value + 2;
    }
  ]) benchmark;
}
```
I then ran hyperfine on all of these (except the current implementation, since it's way too slow to execute for a 250k-length list):

Hyperfine results
```
Benchmark 1: nix-instantiate --eval --strict ./benchmark.nix -A logarithmic-base > /dev/null
  Time (mean ± σ):     835.6 ms ±   5.9 ms    [User: 657.3 ms, System: 174.3 ms]
  Range (min … max):   821.8 ms … 848.9 ms    20 runs
 
Benchmark 2: nix-instantiate --eval --strict ./benchmark.nix -A logarithmic-optimized > /dev/null
  Time (mean ± σ):     797.4 ms ±   5.2 ms    [User: 622.7 ms, System: 171.0 ms]
  Range (min … max):   788.0 ms … 808.4 ms    20 runs
 
Benchmark 3: nix-instantiate --eval --strict ./benchmark.nix -A no-merge-base > /dev/null
  Time (mean ± σ):     792.4 ms ±   6.0 ms    [User: 645.5 ms, System: 142.8 ms]
  Range (min … max):   780.6 ms … 805.0 ms    20 runs
 
Benchmark 4: nix-instantiate --eval --strict ./benchmark.nix -A no-merge-save-memory > /dev/null
  Time (mean ± σ):     905.4 ms ±  10.3 ms    [User: 766.7 ms, System: 134.3 ms]
  Range (min … max):   891.2 ms … 938.9 ms    20 runs
 
Benchmark 5: nix-instantiate --eval --strict ./benchmark.nix -A no-merge-waste-memory > /dev/null
  Time (mean ± σ):     769.1 ms ±   9.2 ms    [User: 620.5 ms, System: 144.8 ms]
  Range (min … max):   753.7 ms … 789.6 ms    20 runs

Benchmark 6: nix-instantiate --eval --strict ./benchmark.nix -A no-merge-new-api > /dev/null
  Time (mean ± σ):     640.5 ms ±   9.1 ms    [User: 525.9 ms, System: 111.3 ms]
  Range (min … max):   626.2 ms … 660.0 ms    20 runs
 
Benchmark 7: nix-instantiate --eval --strict ./benchmark.nix -A no-merge-new-api-waste-memory > /dev/null
  Time (mean ± σ):     600.5 ms ±   8.9 ms    [User: 478.8 ms, System: 118.8 ms]
  Range (min … max):   590.5 ms … 622.4 ms    20 runs
```
The fastest function that didn't break compat was:
```nix
    no-merge-waste-memory =
      f: v:
      listToAttrs (
        concatLists (
          attrValues (
            mapAttrs (
              name: value: attrValues (mapAttrs (name: value: { inherit name value; }) (f name value))
            ) v
          )
        )
      );

  # with normal nixpkgs abstractions for reaadability. regresses to 789ms,
  # about the same as logarithmic-optimized - but i think avoiding merging
  # at all is worth it 
  no-merge-waste-memory-abstracted =
    f: v: listToAttrs (concatLists (mapAttrsToList (name: value: attrsToList (f name value)) v));
```
While if we allow breaking compat, we get a 30% performance improvement and end up with:
```nix
  no-merge-new-api-waste-memory = f: v: listToAttrs (concatLists (attrValues (mapAttrs f v)));

  # no perf loss from abstracting, since it happens outside the hot loop
  no-merge-new-api-waste-memory-abstracted = f: v: listToAttrs (concatLists (mapAttrsToList f v));
```
I'm happy to PR either/both of these, as an incremental improvement and a recommended function respectively. Feel free to try to beat my fastest versions.
