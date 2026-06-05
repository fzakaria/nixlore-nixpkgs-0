From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `concatMapAttrs` is a bad and slow function
Date: Fri, 05 Jun 2026 23:00:14 +0000
Message-ID: <528515.c4636248192@nixpkgs.nixlore.dev>
In-Reply-To: <528515@nixpkgs.nixlore.dev>
References: <528515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528515#issuecomment-4636248192
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `mergeAttrsList`, the original function becomes _much_ better. I bumped up the list to a million elements, since both were pretty fast. The mergeAttrsList version takes 5.2 seconds, while the listToAttrs version takes 3.5 seconds. 

Stats diff for the `mergeAttrsList` vs the `attrValues` approach:
```json
{
  "attrset": {
    "lookups": "+16666633.33%",
    "merges": "-100%",
    "mergeCopies": "-100%"
  },
  "list": {
    "concats": false
  },
  "parser": {
    "expressions": null
  },
  "memory": {
    "envs": "-42.86%",
    "list": "+200%",
    "sets": "-71.03%",
    "symbols": null,
    "values": "-23.08%",
    "total": "-53.8%"
  },
  "speed": {
    "primops": "-90%",
    "functionCalls": "-42.86%",
    "thunksMade": "-11.11%",
    "thunksAvoided": "-83.33%"
  }
}
```
