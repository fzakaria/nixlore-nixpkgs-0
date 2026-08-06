From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.fileset: Optimise source filters
Date: Thu, 06 Aug 2026 21:33:58 +0000
Message-ID: <549885.c5209271037@nixpkgs.nixlore.dev>
In-Reply-To: <549885@nixpkgs.nixlore.dev>
References: <549885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549885#issuecomment-5209271037
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Put each of the changes through my jq stats diff tool to view the difference easier.

`unions` diff:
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
    "expressions": "+0.42%"
  },
  "memoryBytes": {
    "envs": "-46.6%",
    "list": "-20.5%",
    "sets": "-16.32%",
    "symbols": "-0%",
    "values": "-47.18%",
    "total": "-40.87%"
  },
  "speed": {
    "primops": "-51.38%",
    "functionCalls": "-43.3%",
    "thunksMade": "-46.19%",
    "thunksAvoided": "-53.29%"
  }
}
```
`unions-overlap` diff:
```json
{
  "attrset": {
    "lookups": "-0%",
    "merges": null,
    "mergeCopies": null
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": "+0.42%"
  },
  "memoryBytes": {
    "envs": "-13.92%",
    "list": null,
    "sets": null,
    "symbols": "-0%",
    "values": "-8.68%",
    "total": "-8.78%"
  },
  "speed": {
    "primops": "-28.73%",
    "functionCalls": "-12.05%",
    "thunksMade": "-15.05%",
    "thunksAvoided": "-36.11%"
  }
}
```
`to-source` diff:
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
    "expressions": "+0.38%"
  },
  "memoryBytes": {
    "envs": "-0.52%",
    "list": null,
    "sets": null,
    "symbols": "-0%",
    "values": "-4.3%",
    "total": "-2.14%"
  },
  "speed": {
    "primops": "-1.92%",
    "functionCalls": "-0.62%",
    "thunksMade": "-6.5%",
    "thunksAvoided": "-2.49%"
  }
}
```
