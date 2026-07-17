From: "Lubsch" <Lubsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv: replaceStdenv nixpkgs config option broken
Date: Fri, 17 Jul 2026 00:53:15 +0000
Message-ID: <542759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542759
X-GitHub-Login: Lubsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The `replaceStdenv` config option of nixpkgs isn't working in nixos-unstable.
Afaict, it's been broken by https://github.com/NixOS/nixpkgs/pull/528635, specifically the change https://github.com/NixOS/nixpkgs/pull/528635/changes#diff-3209527bd27cbc775f579b1e295b0264c850859c7245d526965cec456b8c70a4L7 which makes the import of https://github.com/NixOS/nixpkgs/blob/3caf6c92cef23e58998eadcd85c3e1d3154d0391/pkgs/stdenv/default.nix fail at https://github.com/NixOS/nixpkgs/blob/3caf6c92cef23e58998eadcd85c3e1d3154d0391/pkgs/stdenv/custom/default.nix#L12 because of the missing `crossOverlays` argument.

This should be fixed by changing the parameter `crossOverlays` back to `crossOverlays ? [] `

### Steps to reproduce

```nix
{
  inputs = {
    # nixos-26.05
    nixpkgs-stable.url = "github:nixos/nixpkgs/4382ed2b7a6839d4280a9b386db49cbc5907414d";
    # nixos-unstable
    nixpkgs-unstable.url = "github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46";
  };
  outputs =
    { nixpkgs-unstable, nixpkgs-stable, ... }:
    let
      importPkgs = nixpkgs: system: import nixpkgs {
        inherit system;
        config.replaceStdenv = { pkgs }: pkgs.ccacheStdenv;
      };
      inherit (nixpkgs-stable) lib;
    in
    {
      packages = lib.genAttrs lib.systems.flakeExposed (system: {
        stable = (importPkgs nixpkgs-stable system).writeShellScriptBin "hello" "echo hello";
        unstable = (importPkgs nixpkgs-unstable system).writeShellScriptBin "hello" "echo hello";
      });
    };
}
```
Here is a flake with two nixpkgs inputs: The current `nixos-unstable` and `-stable` revisions as of time of writing.
Running `nix build .#stable` works as expected but `nix build .#unstable` has an error (see below).

### Expected behaviour

You can use a `pkgs` instance with the `replaceStdenv` option applied withour errors.

### Screenshots

_No response_

### Relevant log output

```console

~/stdenv-test > nix build .\#unstable --show-trace
error:
       … from call site
         at /nix/store/qigxl2gzdxa7az0j8hizcv0j3b2yddg2-source/flake.nix:18:21:
           17|         stable = (importPkgs nixpkgs-stable system).writeShellScriptBin "hello" "echo hello";
           18|         unstable = (importPkgs nixpkgs-unstable system).writeShellScriptBin "hello" "echo hello";
             |                     ^
           19|       });

       … while calling 'importPkgs'
         at /nix/store/qigxl2gzdxa7az0j8hizcv0j3b2yddg2-source/flake.nix:9:29:
            8|     let
            9|       importPkgs = nixpkgs: system: import nixpkgs {
             |                             ^
           10|         inherit system;

       … from call site
         at /nix/store/qigxl2gzdxa7az0j8hizcv0j3b2yddg2-source/flake.nix:9:37:
            8|     let
            9|       importPkgs = nixpkgs: system: import nixpkgs {
             |                                     ^
           10|         inherit system;

       … while calling anonymous lambda
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/pkgs/top-level/impure.nix:12:1:
           11|
           12| {
             | ^
           13|   # We put legacy `system` into `localSystem`, if `localSystem` was not passed.

       … from call site
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/pkgs/top-level/impure.nix:55:1:
           54|
           55| import ./. (
             | ^
           56|   removeAttrs args [ "system" ]

       … while calling anonymous lambda
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/pkgs/top-level/default.nix:21:1:
           20|
           21| {
             | ^
           22|   # The system packages will be built on. See the manual for the

       … from call site
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/pkgs/top-level/default.nix:256:1:
          255| in
          256| checked pkgs
             | ^
          257|

       … while calling anonymous lambda
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/lib/trivial.nix:1003:52:
         1002|   */
         1003|   throwIf = cond: msg: if cond then throw msg else x: x;
             |                                                    ^
         1004|

       … from call site
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/pkgs/top-level/default.nix:221:16:
          220|
          221|   fixedPoint = boot stages;
             |                ^
          222|

       … while calling anonymous lambda
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/pkgs/stdenv/booter.nix:42:1:
           41| # other words, this does a foldr not foldl.
           42| stageFuns:
             | ^
           43| let

       … from call site
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/pkgs/stdenv/booter.nix:165:10:
          164|
          165|   pkgs = dfold folder postStage (_: { }) withAllowCustomOverrides;
             |          ^
          166|

       … while calling 'dfold'
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/pkgs/stdenv/booter.nix:63:21:
           62|   dfold =
           63|     op: lnul: rnul: list:
             |                     ^
           64|     let

       … from call site
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/pkgs/stdenv/booter.nix:78:13:
           77|       lapp = lnul cur;
           78|       cur = go lapp 0;
             |             ^
           79|     in

       … while calling 'go'
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/pkgs/stdenv/booter.nix:67:15:
           66|       go =
           67|         pred: n:
             |               ^
           68|         if n == len then

       … while evaluating a branch condition
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/pkgs/stdenv/booter.nix:68:9:
           67|         pred: n:
           68|         if n == len then
             |         ^
           69|           rnul pred

       … while calling the 'length' builtin
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/pkgs/stdenv/booter.nix:65:13:
           64|     let
           65|       len = builtins.length list;
             |             ^
           66|       go =

       … from call site
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/pkgs/stdenv/booter.nix:85:30:
           84|   # isn't already set.
           85|   withAllowCustomOverrides = lib.lists.imap1 (
             |                              ^
           86|     index: stageFun: prevStage:

       … while calling 'imap1'
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/lib/lists.nix:350:14:
          349|   */
          350|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |              ^
          351|

       … while calling the 'genList' builtin
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/lib/lists.nix:350:20:
          349|   */
          350|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                    ^
          351|

       … while evaluating the second argument passed to builtins.genList

       … while calling the 'length' builtin
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/lib/lists.nix:350:60:
          349|   */
          350|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                                            ^
          351|

       … from call site
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/pkgs/stdenv/booter.nix:91:6:
           90|     { allowCustomOverrides = index == 1; } // (stageFun prevStage)
           91|   ) (lib.lists.reverseList stageFuns);
             |      ^
           92|

       … while calling 'reverseList'
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/lib/lists.nix:1126:5:
         1125|   reverseList =
         1126|     xs:
             |     ^
         1127|     let

       … while calling the 'genList' builtin
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/lib/lists.nix:1131:5:
         1130|     in
         1131|     genList (n: elemAt xs (lastIndex - n)) (lastIndex + 1);
             |     ^
         1132|

       … while evaluating the second argument passed to builtins.genList

       … while calling the 'sub' builtin
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/lib/lists.nix:1129:29:
         1128|       # subtract one to save an __sub call on every element
         1129|       lastIndex = length xs - 1;
             |                             ^
         1130|     in

       … while calling the 'length' builtin
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/lib/lists.nix:1129:19:
         1128|       # subtract one to save an __sub call on every element
         1129|       lastIndex = length xs - 1;
             |                   ^
         1130|     in

       … from call site
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/pkgs/top-level/default.nix:210:12:
          209|
          210|   stages = stdenvStages {
             |            ^
          211|     inherit

       … while calling anonymous lambda
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/pkgs/stdenv/default.nix:7:1:
            6|
            7| {
             | ^
            8|   # Args just for stdenvs' usage

       … from call site
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/pkgs/stdenv/default.nix:49:18:
           48|
           49|   stagesCustom = import ./custom commonArgs;
             |                  ^
           50|

       … while calling anonymous lambda
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/pkgs/stdenv/custom/default.nix:1:1:
            1| {
             | ^
            2|   lib,

       … from call site
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/pkgs/stdenv/custom/default.nix:12:16:
           11| let
           12|   bootStages = import ../. {
             |                ^
           13|     inherit

       error: function 'anonymous lambda' called without required argument 'crossOverlays'
       at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/pkgs/stdenv/default.nix:7:1:
            6|
            7| {
             | ^
            8|   # Args just for stdenvs' usage
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.2, NixOS, 26.11 (Zokor), 26.11.20260715.753cc8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.1`
 - nixpkgs: `/nix/store/7hlsbdxjq2mgczhlipabzn52sarzx0yd-source`

### Notify maintainers

@qweered (committer of https://github.com/NixOS/nixpkgs/pull/528635)
@philiptaron (reviewer of that PR)
@byteforge38 (created PR that introduces `replaceStdenv`)
@jopejoe1 (a reviewer of that PR)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/542759
