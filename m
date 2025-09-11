From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: fix local full eval
Date: Thu, 11 Sep 2025 17:44:11 +0000
Message-ID: <442035.c3282046243@nixpkgs.nixlore.dev>
In-Reply-To: <442035@nixpkgs.nixlore.dev>
References: <442035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442035#issuecomment-3282046243
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we have IFD there anywhere.

`eval.full` relies on it. Did you try the command? It fails like so:
```
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'compare'
         whose name attribute is located at /nix/store/qdpngwc9f0rr4ph265nwwz4hmfq8xjz9-source/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'AFTER_DIR' of derivation 'compare'

       … while calling anonymous lambda
         at /nix/store/qdpngwc9f0rr4ph265nwwz4hmfq8xjz9-source/pkgs/stdenv/generic/make-derivation.nix:798:14:
          797|         mapAttrs (
          798|           n: v:
             |              ^
          799|           assert assertMsg (isString v || isBool v || isInt v || isDerivation v)

       … in the condition of the assert statement
         at /nix/store/qdpngwc9f0rr4ph265nwwz4hmfq8xjz9-source/pkgs/stdenv/generic/make-derivation.nix:799:11:
          798|           n: v:
          799|           assert assertMsg (isString v || isBool v || isInt v || isDerivation v)
             |           ^
          800|             "The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `${n}` attribute is of type ${builtins.typeOf v}.";

       … from call site
         at /nix/store/qdpngwc9f0rr4ph265nwwz4hmfq8xjz9-source/pkgs/stdenv/generic/make-derivation.nix:799:18:
          798|           n: v:
          799|           assert assertMsg (isString v || isBool v || isInt v || isDerivation v)
             |                  ^
          800|             "The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `${n}` attribute is of type ${builtins.typeOf v}.";

       … while calling 'assertMsg'
         at /nix/store/qdpngwc9f0rr4ph265nwwz4hmfq8xjz9-source/lib/asserts.nix:50:21:
           49|   # TODO(Profpatsch): add tests that check stderr
           50|   assertMsg = pred: msg: pred || builtins.throw msg;
             |                     ^
           51|

       … in the left operand of the OR (||) operator
         at /nix/store/qdpngwc9f0rr4ph265nwwz4hmfq8xjz9-source/lib/asserts.nix:50:31:
           49|   # TODO(Profpatsch): add tests that check stderr
           50|   assertMsg = pred: msg: pred || builtins.throw msg;
             |                               ^
           51|

       … in the left operand of the OR (||) operator
         at /nix/store/qdpngwc9f0rr4ph265nwwz4hmfq8xjz9-source/pkgs/stdenv/generic/make-derivation.nix:799:63:
          798|           n: v:
          799|           assert assertMsg (isString v || isBool v || isInt v || isDerivation v)
             |                                                               ^
          800|             "The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `${n}` attribute is of type ${builtins.typeOf v}.";

       … in the left operand of the OR (||) operator
         at /nix/store/qdpngwc9f0rr4ph265nwwz4hmfq8xjz9-source/pkgs/stdenv/generic/make-derivation.nix:799:52:
          798|           n: v:
          799|           assert assertMsg (isString v || isBool v || isInt v || isDerivation v)
             |                                                    ^
          800|             "The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `${n}` attribute is of type ${builtins.typeOf v}.";

       … in the left operand of the OR (||) operator
         at /nix/store/qdpngwc9f0rr4ph265nwwz4hmfq8xjz9-source/pkgs/stdenv/generic/make-derivation.nix:799:40:
          798|           n: v:
          799|           assert assertMsg (isString v || isBool v || isInt v || isDerivation v)
             |                                        ^
          800|             "The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `${n}` attribute is of type ${builtins.typeOf v}.";

       … while calling the 'isString' builtin
         at /nix/store/qdpngwc9f0rr4ph265nwwz4hmfq8xjz9-source/pkgs/stdenv/generic/make-derivation.nix:799:29:
          798|           n: v:
          799|           assert assertMsg (isString v || isBool v || isInt v || isDerivation v)
             |                             ^
          800|             "The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `${n}` attribute is of type ${builtins.typeOf v}.";

       … while calling the 'storePath' builtin
         at /home/philip/Code/github.com/philiptaron/nixpkgs/working/ci/eval/compare/default.nix:16:14:
           15| let
           16|   combined = builtins.storePath combinedDir;
             |              ^
           17|

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'combined-eval'
         whose name attribute is located at /nix/store/qdpngwc9f0rr4ph265nwwz4hmfq8xjz9-source/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'buildCommand' of derivation 'combined-eval'
         at /nix/store/qdpngwc9f0rr4ph265nwwz4hmfq8xjz9-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixpkgs-eval-diffs'
         whose name attribute is located at /nix/store/qdpngwc9f0rr4ph265nwwz4hmfq8xjz9-source/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'paths' of derivation 'nixpkgs-eval-diffs'
         at /nix/store/qdpngwc9f0rr4ph265nwwz4hmfq8xjz9-source/pkgs/build-support/trivial-builders/default.nix:618:11:
          617|           inherit preferLocalBuild allowSubstitutes;
          618|           paths = mapPaths (path: "${path}${stripPrefix}") paths;
             |           ^
          619|           passAsFile = [ "paths" ];

       … while calling anonymous lambda
         at /nix/store/qdpngwc9f0rr4ph265nwwz4hmfq8xjz9-source/pkgs/build-support/trivial-builders/default.nix:600:11:
          599|         map (
          600|           path:
             |           ^
          601|           if path == null then

       … from call site
         at /nix/store/qdpngwc9f0rr4ph265nwwz4hmfq8xjz9-source/pkgs/build-support/trivial-builders/default.nix:606:13:
          605|           else
          606|             f path
             |             ^
          607|         ) paths;

       … while calling anonymous lambda
         at /nix/store/qdpngwc9f0rr4ph265nwwz4hmfq8xjz9-source/pkgs/build-support/trivial-builders/default.nix:618:29:
          617|           inherit preferLocalBuild allowSubstitutes;
          618|           paths = mapPaths (path: "${path}${stripPrefix}") paths;
             |                             ^
          619|           passAsFile = [ "paths" ];

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'diff'
         whose name attribute is located at /nix/store/qdpngwc9f0rr4ph265nwwz4hmfq8xjz9-source/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'buildCommand' of derivation 'diff'
         at /nix/store/qdpngwc9f0rr4ph265nwwz4hmfq8xjz9-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … while calling the 'storePath' builtin
         at /home/philip/Code/github.com/philiptaron/nixpkgs/working/ci/eval/diff.nix:15:11:
           14|   before = builtins.storePath beforeDir;
           15|   after = builtins.storePath afterDir;
             |           ^
           16|

       error: path '/nix/store/l97f2vbxnydlixgk6lkky2pmbd43w68g-nixpkgs-eval-aarch64-linux' does not exist and cannot be created
```
