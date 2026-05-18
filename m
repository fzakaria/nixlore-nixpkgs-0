From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.customisation: small performance improvements for `extendDerivation`
Date: Mon, 18 May 2026 16:56:29 +0000
Message-ID: <520652.c4479916360@nixpkgs.nixlore.dev>
In-Reply-To: <520652@nixpkgs.nixlore.dev>
References: <520652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520652#issuecomment-4479916360
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a commit turning it into a function call. It regresses stats a bit compared to the previous commit:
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
    "expressions": "-0.01%"
  },
  "memory": {
    "envs": "+0.53%",
    "list": null,
    "sets": null,
    "symbols": "+0%",
    "values": "+0.23%",
    "total": "+0.1%"
  },
  "speed": {
    "primops": null,
    "functionCalls": "+0.37%",
    "thunksMade": "+0.5%",
    "thunksAvoided": "+0.21%"
  }
}
```
But it 's still an improvement compared to before the PR.
