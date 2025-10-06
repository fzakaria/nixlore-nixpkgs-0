From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: establish builtins prefix convention for prelude
Date: Mon, 06 Oct 2025 20:32:11 +0000
Message-ID: <449123.rc2408427240@nixpkgs.nixlore.dev>
In-Reply-To: <449123.rc2406052818@nixpkgs.nixlore.dev>
References: <449123@nixpkgs.nixlore.dev> <449123.rc2406052818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449123#discussion_r2408427240
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -683,6 +661,15 @@ If you have any problems with formatting, please ping the [formatting team](http
> [...]
> - `map`
> - `null`
> - `placeholder`
> - `removeAttrs`
> - `scopedImport`
> - `throw`
> - `toString`
> - `true` |

This isn't the correct "Use `builtins`" list. Here's what I get:

Save this as `t.nix`:

```
builtins.attrNames (removeAttrs builtins [ "abort" "baseNameOf" "break" "derivation" "derivationStrict" "dirOf" "false" "fetchGit" "fetchMercurial" "fetchTarball" "fetchTree" "fromTOML" "import" "isNull" "map" "null" "placeholder" "removeAttrs" "scopedImport" "throw" "toString" "true" ])
```

Run it with `nix-instantiate --strict --json --eval t.nix  | jq -r '.[] | "1. " + .'`:

1. add
1. addDrvOutputDependencies
1. addErrorContext
1. all
1. any
1. appendContext
1. attrNames
1. attrValues
1. bitAnd
1. bitOr
1. bitXor
1. builtins
1. catAttrs
1. ceil
1. compareVersions
1. concatLists
1. concatMap
1. concatStringsSep
1. convertHash
1. currentSystem
1. currentTime
1. deepSeq
1. div
1. elem
1. elemAt
1. fetchurl
1. filter
1. filterSource
1. findFile
1. flakeRefToString
1. floor
1. foldl'
1. fromJSON
1. functionArgs
1. genList
1. genericClosure
1. getAttr
1. getContext
1. getEnv
1. getFlake
1. groupBy
1. hasAttr
1. hasContext
1. hashFile
1. hashString
1. head
1. intersectAttrs
1. isAttrs
1. isBool
1. isFloat
1. isFunction
1. isInt
1. isList
1. isPath
1. isString
1. langVersion
1. length
1. lessThan
1. listToAttrs
1. mapAttrs
1. match
1. mul
1. nixPath
1. nixVersion
1. parseDrvName
1. parseFlakeRef
1. partition
1. path
1. pathExists
1. readDir
1. readFile
1. readFileType
1. replaceStrings
1. seq
1. sort
1. split
1. splitVersion
1. storeDir
1. storePath
1. stringLength
1. sub
1. substring
1. tail
1. toFile
1. toJSON
1. toPath
1. toXML
1. trace
1. traceVerbose
1. tryEval
1. typeOf
1. unsafeDiscardOutputDependency
1. unsafeDiscardStringContext
1. unsafeGetAttrPos
1. warn
1. zipAttrsWith
