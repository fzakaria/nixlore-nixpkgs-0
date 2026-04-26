From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] stdenv.mkDerivation: small performance wins
Date: Sun, 26 Apr 2026 16:15:47 +0000
Message-ID: <513729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513729
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a once-over of the file, changing a few small things that can save on evaluation time.

Since I'd prefer not to eval-the-world for every change, I choose to eval `pkgs.git` for each commit defined here with a custom jq script.
```jsonc
// First commit performance diff
{
  "attrset": {
    "lookups": 0,
    "merges": 0,
    "mergeCopies": 0
  },
  "list": {
    "concats": 0
  },
  "parser": {
    "expressions": -3
  },
  "memory": {
    "envs": -11000,
    "list": 0,
    "sets": 0,
    "symbols": -26,
    "values": -22000,
    "total": -33026
  },
  "speed": {
    "primops": 0,
    "functionCalls": 0,
    "thunksMade": -1375,
    "thunksAvoided": 0
  }
}

// Second commit performance diff
{
  "attrset": {
    "lookups": 0,
    "merges": 0,
    "mergeCopies": 0
  },
  "list": {
    "concats": 0
  },
  "parser": {
    "expressions": -6
  },
  "memory": {
    "envs": -11520,
    "list": 0,
    "sets": 0,
    "symbols": -33,
    "values": -13968,
    "total": -25521
  },
  "speed": {
    "primops": 0,
    "functionCalls": 0,
    "thunksMade": -873,
    "thunksAvoided": -306
  }
}

❯ jq -s -f merge.jq 3.json 4.json
{
  "attrset": {
    "lookups": 0,
    "merges": 0,
    "mergeCopies": 0
  },
  "list": {
    "concats": 0
  },
  "parser": {
    "expressions": 0
  },
  "memory": {
    "envs": -11000,
    "list": 0,
    "sets": 0,
    "symbols": -11,
    "values": -22000,
    "total": -33011
  },
  "speed": {
    "primops": 0,
    "functionCalls": 0,
    "thunksMade": -1375,
    "thunksAvoided": 0
  }
}

// Fourth commit performance diff
{
  "attrset": {
    "lookups": 0,
    "merges": 0,
    "mergeCopies": 0
  },
  "list": {
    "concats": 0
  },
  "parser": {
    "expressions": -1
  },
  "memory": {
    "envs": -11000,
    "list": 0,
    "sets": 0,
    "symbols": -17,
    "values": -22000,
    "total": -33017
  },
  "speed": {
    "primops": 0,
    "functionCalls": 0,
    "thunksMade": -1375,
    "thunksAvoided": 0
  }
}

// Fifth commit performance diff
{
  "attrset": {
    "lookups": -253,
    "merges": 0,
    "mergeCopies": 0
  },
  "list": {
    "concats": 0
  },
  "parser": {
    "expressions": -9
  },
  "memory": {
    "envs": 0,
    "list": 0,
    "sets": 0,
    "symbols": 0,
    "values": 0,
    "total": 0
  },
  "speed": {
    "primops": 0,
    "functionCalls": 0,
    "thunksMade": 0,
    "thunksAvoided": 0
  }
}
// Sixth commit performance diff
{
  "attrset": {
    "lookups": 43,
    "merges": 0,
    "mergeCopies": 0
  },
  "list": {
    "concats": 0
  },
  "parser": {
    "expressions": 1
  },
  "memory": {
    "envs": -11000,
    "list": 0,
    "sets": 0,
    "symbols": -9,
    "values": -22000,
    "total": -33009
  },
  "speed": {
    "primops": 0,
    "functionCalls": 0,
    "thunksMade": -1375,
    "thunksAvoided": 0
  }
}

// Seventh commit performance diff
{
  "attrset": {
    "lookups": -4145,
    "merges": 0,
    "mergeCopies": 0
  },
  "list": {
    "concats": 0
  },
  "parser": {
    "expressions": -3
  },
  "memory": {
    "envs": -35336,
    "list": -12000,
    "sets": -23328,
    "symbols": 0,
    "values": -41600,
    "total": -112264
  },
  "speed": {
    "primops": -1500,
    "functionCalls": -1514,
    "thunksMade": -2600,
    "thunksAvoided": -400
  }
}

// Eighth commit performance diff
{
  "attrset": {
    "lookups": -1744,
    "merges": 0,
    "mergeCopies": 0
  },
  "list": {
    "concats": 0
  },
  "parser": {
    "expressions": -10
  },
  "memory": {
    "envs": 0,
    "list": 0,
    "sets": 0,
    "symbols": 0,
    "values": -5216,
    "total": -5216
  },
  "speed": {
    "primops": -1701,
    "functionCalls": 0,
    "thunksMade": -326,
    "thunksAvoided": -1375
  }
}

// Ninth commit performance diff
{
  "attrset": {
    "lookups": 15,
    "merges": 0,
    "mergeCopies": 0
  },
  "list": {
    "concats": 0
  },
  "parser": {
    "expressions": -12
  },
  "memory": {
    "envs": 0,
    "list": 0,
    "sets": 0,
    "symbols": 0,
    "values": 0,
    "total": 0
  },
  "speed": {
    "primops": 0,
    "functionCalls": 0,
    "thunksMade": 0,
    "thunksAvoided": -11808
  }
}

// Tenth commit performance diff (the big one)
{
  "attrset": {
    "lookups": 0,
    "merges": 0,
    "mergeCopies": 0
  },
  "list": {
    "concats": 0
  },
  "parser": {
    "expressions": -46
  },
  "memory": {
    "envs": 66000,
    "list": -47472,
    "sets": 0,
    "symbols": 110,
    "values": -152032,
    "total": -133394
  },
  "speed": {
    "primops": -11818,
    "functionCalls": 0,
    "thunksMade": -9502,
    "thunksAvoided": -5914
  }
}

// Eleventh commit performance diff
{
  "attrset": {
    "lookups": -326,
    "merges": 0,
    "mergeCopies": 0
  },
  "list": {
    "concats": 0
  },
  "parser": {
    "expressions": -29
  },
  "memory": {
    "envs": -5216,
    "list": 0,
    "sets": 0,
    "symbols": 0,
    "values": -5216,
    "total": -10432
  },
  "speed": {
    "primops": 0,
    "functionCalls": 0,
    "thunksMade": -326,
    "thunksAvoided": 0
  }
}

// Twelfth commit performance diff
{
  "attrset": {
    "lookups": -28,
    "merges": 0,
    "mergeCopies": 0
  },
  "list": {
    "concats": -76
  },
  "parser": {
    "expressions": -16
  },
  "memory": {
    "envs": -1344,
    "list": -12768,
    "sets": 0,
    "symbols": 0,
    "values": -22896,
    "total": -37008
  },
  "speed": {
    "primops": -56,
    "functionCalls": -84,
    "thunksMade": -1431,
    "thunksAvoided": 1159
  }
}
```
For posterity, here's the jq script used:
```jq
def prettify: {
  "attrset": {
    "lookups": .nrLookups,
    "merges": .nrOpUpdates,
    "mergeCopies": .nrOpUpdateValuesCopied
  },
  "list": {
    "concats": .list.concats,
  },
  "parser": {
    expressions: .nrExprs
  },
  "memory": {
    "envs": .envs.bytes,
    "list": .list.bytes,
    "sets": .sets.bytes,
    "symbols": .symbols.bytes,
    "values": .values.bytes,
    "total": .envs.bytes + .list.bytes + .sets.bytes + .symbols.bytes + .values.bytes
  },
  "speed": {
    "primops": .nrPrimOpCalls,
    "functionCalls": .nrFunctionCalls,
    "thunksMade": .nrThunks,
    "thunksAvoided": .nrAvoided,
  }
};

[(.[] | prettify)] as [$stats_before, $stats_after] |
reduce ($stats_before | paths(numbers)) as $path (
  $stats_after;
    setpath(
      $path;
      getpath($path) as $after |
      ($stats_before | getpath($path)) as $before |
      if $before == 0 then
        false
      else
        ($after - $before)
      end
    )
)
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/513729
base-commit: ed52331935e2e1d1f9c7a70a17b2570bbf1892e0
