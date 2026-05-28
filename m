From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: remove lib.warnIf from most critical functions
Date: Thu, 28 May 2026 04:11:31 +0000
Message-ID: <524541.c4560770595@nixpkgs.nixlore.dev>
In-Reply-To: <524541@nixpkgs.nixlore.dev>
References: <524541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524541#issuecomment-4560770595
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the diff for each commit on `pkgs.firefox`.
```jsonc
// first commit
{
  "attrset": {
    "lookups": "-0.01%",
    "merges": null,
    "mergeCopies": null
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": "+0%"
  },
  "memory": {
    "envs": "-0.18%",
    "list": null,
    "sets": null,
    "symbols": null,
    "values": "-0.06%",
    "total": "-0.03%"
  },
  "speed": {
    "primops": null,
    "functionCalls": "-0.32%",
    "thunksMade": "-0.14%",
    "thunksAvoided": null
  }
}
// second commit
{
  "attrset": {
    "lookups": null,
    "merges": null,
    "mergeCopies": null
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": "+0%"
  },
  "memory": {
    "envs": "-0.01%",
    "list": null,
    "sets": null,
    "symbols": null,
    "values": "-0%",
    "total": "-0%"
  },
  "speed": {
    "primops": null,
    "functionCalls": "-0.02%",
    "thunksMade": "-0.01%",
    "thunksAvoided": null
  }
}
// third commit
{
  "attrset": {
    "lookups": "-0.1%",
    "merges": null,
    "mergeCopies": null
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": "+0%"
  },
  "memory": {
    "envs": "-0.12%",
    "list": null,
    "sets": null,
    "symbols": null,
    "values": "-0.01%",
    "total": "-0.01%"
  },
  "speed": {
    "primops": "-0%",
    "functionCalls": "-0.21%",
    "thunksMade": "-0.03%",
    "thunksAvoided": "-0.08%"
  }
}
// fourth commit
{
  "attrset": {
    "lookups": "-0.34%",
    "merges": null,
    "mergeCopies": null
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": "+0%"
  },
  "memory": {
    "envs": "-0.42%",
    "list": null,
    "sets": null,
    "symbols": null,
    "values": "-0.1%",
    "total": "-0.06%"
  },
  "speed": {
    "primops": null,
    "functionCalls": "-0.73%",
    "thunksMade": "-0.22%",
    "thunksAvoided": "-0.13%"
  }
}
```
The second one shows a tiny diff because it's changing lib/modules, so here's the diff from the second commit for my personal config:
```json
{
  "attrset": {
    "lookups": null,
    "merges": null,
    "mergeCopies": null
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": "+0%"
  },
  "memory": {
    "envs": "-0.63%",
    "list": null,
    "sets": null,
    "symbols": null,
    "values": "-0.41%",
    "total": "-0.24%"
  },
  "speed": {
    "primops": null,
    "functionCalls": "-0.96%",
    "thunksMade": "-0.61%",
    "thunksAvoided": null
  }
}
```
I don't have the original profile results that I used, but here's a screenshot from another bench I just ran on master.
```nix
nix eval --expr '(import ../../projects/nixos/nixos.nix).$hostname.config.system.build.toplevel'  --impure --eval-profiler flamegraph --eval-profiler-frequency 20000 --eval-profile-file /tmp/nix.profile
```
https://github.com/user-attachments/assets/2da3e422-df7f-41e1-abd2-49b770b71436
The lib/modules.nix is the most meaningful improvement. You can see lib/strings there as well for hasInfix which I didn't change, but I have a [separate PR](github.com/NixOS/nixpkgs/pull/519085) to make it possible to partially apply those functions, so I'm not concerned about it. It's also only 0.02%.
