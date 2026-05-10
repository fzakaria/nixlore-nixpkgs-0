From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.options: several small performance cleanups
Date: Sun, 10 May 2026 21:45:42 +0000
Message-ID: <517802.rc3215575277@nixpkgs.nixlore.dev>
In-Reply-To: <517802.rc3214861203@nixpkgs.nixlore.dev>
References: <517802@nixpkgs.nixlore.dev> <517802.rc3214861203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517802#discussion_r3215575277
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -498,26 +508,33 @@ rec {
> [...]
> +              showDefs [
> +                first
> +                def
> +              ]
> +            }\n${prioritySuggestion}"
> +          else
> +            first
> +        ) (head defs) (tail defs)).value;

Turns out almost nothing makes it past `if length defs == 1` for `mergeEqualOption`. I saw only one instance of it in the minimal config, and 15 instances in my own config. Of them, almost all the lengths were 2:
```nix
trace: 2
trace: 2
trace: 7
trace: 2
trace: 2
trace: 2
trace: 2
trace: 2
trace: 2
trace: 2
trace: 2
trace: 2
trace: 2
trace: 2
trace: 2
```
Stat diff is tiny. Don't think it really matters.
```json
{
  "attrset": {
    "lookups": 12,
    "merges": 0,
    "mergeCopies": 0
  },
  "list": {
    "concats": 0
  },
  "parser": {
    "expressions": -4
  },
  "memory": {
    "envs": 240,
    "list": -160,
    "sets": 0,
    "symbols": 0,
    "values": -240,
    "total": -160
  },
  "speed": {
    "primops": -15,
    "functionCalls": 15,
    "thunksMade": -15,
    "thunksAvoided": 0
  }
}
```
