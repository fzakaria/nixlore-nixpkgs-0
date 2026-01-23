From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: re-export missing builtins in lib
Date: Fri, 23 Jan 2026 08:23:21 +0000
Message-ID: <482743.c3789013288@nixpkgs.nixlore.dev>
In-Reply-To: <482743@nixpkgs.nixlore.dev>
References: <482743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482743#issuecomment-3789013288
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*just a comment, won't block on this

still quite a few builtins are not exported

```console
$ nix eval --json --impure --expr 'let lib = import ./lib; in with builtins; with lib; subtractLists (attrNames lib) (attrNames builtins)'
[
  "abort",
  "addDrvOutputDependencies",
  "appendContext",
  "break",
  "builtins",
  "currentSystem",
  "currentTime",
  "derivation",
  "derivationStrict",
  "false",
  "fetchGit",
  "fetchMercurial",
  "fetchTarball",
  "fetchTree",
  "fetchurl",
  "findFile",
  "flakeRefToString",
  "getEnv",
  "getFlake",
  "hashFile",
  "import",
  "isNull",
  "langVersion",
  "nixPath",
  "nixVersion",
  "null",
  "parseFlakeRef",
  "readDir",
  "readFileType",
  "scopedImport",
  "storeDir",
  "storePath",
  "throw",
  "toPath",
  "traceVerbose",
  "true",
  "unsafeDiscardOutputDependency",
  "unsafeDiscardStringContext"
]
```

except for impure ones like `currentSystem` `currentTime` and version related `nixVersion` `langVersion`, i dont see why others can't be exported through lib as well
