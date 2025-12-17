From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Wed, 17 Dec 2025 20:58:28 +0000
Message-ID: <470883.rc2628621927@nixpkgs.nixlore.dev>
In-Reply-To: <470883.rc2627987625@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.rc2627987625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2628621927
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -15,30 +14,47 @@ self: super:
> [...]
>    builtGrammars =
> -    generatedGrammars
> +    parsersWithMeta
>      // lib.concatMapAttrs (
>        k: v:
>        let
> -        replaced = lib.replaceStrings [ "_" ] [ "-" ] k;
> +        replaced = builtins.replaceStrings [ "_" ] [ "-" ] k;

There are situations where it matters, and other situations where it doesn't.

A few NixOS versions ago, we didn't have `lib` aliases for many common builtins. We still don't have aliases for all of them, e.g. there's no `lib.tryEval`, but since https://github.com/NixOS/nixpkgs/pull/321283 generally speaking most commonly used builtins now have a lib alias:

_(interestingly, both the intersection and disjoint have 59 entries in Nix 2.31.2)_

Exceptions to the rule (disjoint)
```
nix-repl> lib = import <nixpkgs/lib>

nix-repl> builtins.removeAttrs builtins (builtins.attrNames lib)
{
  abort = «primop abort»;
  addDrvOutputDependencies = «primop addDrvOutputDependencies»;
  appendContext = «primop appendContext»;
  baseNameOf = «primop baseNameOf»;
  break = «primop break»;
  builtins = { ... };
  ceil = «primop ceil»;
  compareVersions = «primop compareVersions»;
  convertHash = «primop convertHash»;
  currentSystem = "x86_64-linux";
  currentTime = 1766004069;
  derivation = «lambda @ <nix/derivation-internal.nix>:30:1»;
  derivationStrict = «primop derivationStrict»;
  dirOf = «primop dirOf»;
  div = «primop div»;
  false = false;
  fetchGit = «primop fetchGit»;
  fetchMercurial = «primop fetchMercurial»;
  fetchTarball = «primop fetchTarball»;
  fetchTree = «primop fetchTree»;
  fetchurl = «primop fetchurl»;
  filterSource = «primop filterSource»;
  findFile = «primop findFile»;
  flakeRefToString = «primop flakeRefToString»;
  floor = «primop floor»;
  fromJSON = «primop fromJSON»;
  fromTOML = «primop fromTOML»;
  getContext = «primop getContext»;
  getEnv = «primop getEnv»;
  getFlake = «primop getFlake»;
  hasContext = «primop hasContext»;
  hashFile = «primop hashFile»;
  hashString = «primop hashString»;
  import = «primop import»;
  isNull = «primop isNull»;
  langVersion = 6;
  mul = «primop mul»;
  nixPath = [ ... ];
  nixVersion = "2.31.2+1";
  null = null;
  parseDrvName = «primop parseDrvName»;
  parseFlakeRef = «primop parseFlakeRef»;
  placeholder = «primop placeholder»;
  readDir = «primop readDir»;
  readFileType = «primop readFileType»;
  scopedImport = «primop scopedImport»;
  storeDir = "/nix/store";
  storePath = «primop storePath»;
  throw = «primop throw»;
  toFile = «primop toFile»;
  toJSON = «primop toJSON»;
  toPath = «primop toPath»;
  toString = «primop toString»;
  toXML = «primop toXML»;
  traceVerbose = «primop traceVerbose»;
  true = true;
  tryEval = «primop tryEval»;
  unsafeDiscardOutputDependency = «primop unsafeDiscardOutputDependency»;
  unsafeDiscardStringContext = «primop unsafeDiscardStringContext»;
}
```
Available aliases (intersection)

Here we can see which are pure aliases (listed as primop) vs wrapper functions (listed as lambda), at least with Nix 2.31.2 & nixos-unstable 26.05:
```
nix-repl> lib = import <nixpkgs/lib>

nix-repl> builtins.intersectAttrs builtins lib
{
  add = «primop add»;
  addErrorContext = «primop addErrorContext»;
  all = «primop all»;
  any = «primop any»;
  attrNames = «primop attrNames»;
  attrValues = «primop attrValues»;
  bitAnd = «primop bitAnd»;
  bitOr = «primop bitOr»;
  bitXor = «primop bitXor»;
  catAttrs = «primop catAttrs»;
  concatLists = «primop concatLists»;
  concatMap = «primop concatMap»;
  concatStringsSep = «primop concatStringsSep»;
  deepSeq = «primop deepSeq»;
  elem = «primop elem»;
  elemAt = «primop elemAt»;
  filter = «primop filter»;
  foldl' = «lambda foldl' @ /nix/store/3x4zykgw2993df9a4l3dqcl7la79f4hf-source/lib/lists.nix:279:5»;
  functionArgs = «lambda functionArgs @ /nix/store/3x4zykgw2993df9a4l3dqcl7la79f4hf-source/lib/trivial.nix:1041:5»;
  genList = «primop genList»;
  genericClosure = «primop genericClosure»;
  getAttr = «primop getAttr»;
  groupBy = «primop groupBy»;
  hasAttr = «primop hasAttr»;
  head = «primop head»;
  intersectAttrs = «primop intersectAttrs»;
  isAttrs = «primop isAttrs»;
  isBool = «primop isBool»;
  isFloat = «primop isFloat»;
  isFunction = «lambda isFunction @ /nix/store/3x4zykgw2993df9a4l3dqcl7la79f4hf-source/lib/trivial.nix:1057:16»;
  isInt = «primop isInt»;
  isList = «primop isList»;
  isPath = «primop isPath»;
  isString = «primop isString»;
  length = «primop length»;
  lessThan = «primop lessThan»;
  listToAttrs = «primop listToAttrs»;
  map = «primop map»;
  mapAttrs = «primop mapAttrs»;
  match = «primop match»;
  partition = «primop partition»;
  path = { ... };
  pathExists = «primop pathExists»;
  readFile = «primop readFile»;
  removeAttrs = «primop removeAttrs»;
  replaceStrings = «primop replaceStrings»;
  seq = «primop seq»;
  sort = «primop sort»;
  split = «primop split»;
  splitVersion = «primop splitVersion»;
  stringLength = «primop stringLength»;
  sub = «primop sub»;
  substring = «primop substring»;
  tail = «primop tail»;
  trace = «primop trace»;
  typeOf = «primop typeOf»;
  unsafeGetAttrPos = «primop unsafeGetAttrPos»;
  warn = «primop warn»;
  zipAttrsWith = «primop zipAttrsWith»;
}
```
It's also worth noting that sometimes the nixpkgs alias is actually a wrapper around the builtin, adding nixpkgs-specific functionality; e.g. we should prefer [`lib.functionArgs`](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.trivial.functionArgs) over `builtins.functionArgs` because the latter doesn't support the `__functionArgs` attribute used to implement [`lib.setFunctionArgs`](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.trivial.setFunctionArgs) and [`lib.mirrorFunctionArgs`](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.trivial.mirrorFunctionArgs).

Sometimes we also need to use the `lib` alias, because it polyfills the builtin when evaluating with older/alternative nix implementations. E.g. `builtins.warn` was [added in 2.23](https://nix.dev/manual/nix/2.32/release-notes/rl-2.23.html), so [`lib.warn`](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.trivial.warn) should be preferred for backwards compatibility.

Aesthetically, `lib` is shorter and less noisy than `builtins`.
