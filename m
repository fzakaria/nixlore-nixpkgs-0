From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zapret: fix examples
Date: Thu, 11 Sep 2025 12:09:00 +0000
Message-ID: <442014.r3211134205@nixpkgs.nixlore.dev>
In-Reply-To: <442014@nixpkgs.nixlore.dev>
References: <442014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442014#pullrequestreview-3211134205
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your contribution!

The underlying issue here is that the examples were passed as strings when they didn't need to be.

`literalExpression` _does_ solve the issue, because it causes that string to be treated as, well, a literal (pre-rendered) expression. However, none of these examples actually need to be pre-rendered as they are all plain lists of plain strings.

Instead, you can change:
```nix
example = lib.literalExpression ''
  [
    "--dpi-desync=fake,disorder2"
    "--dpi-desync-ttl=1"
    "--dpi-desync-autottl=2"
  ]
'';
```
to:
```nix
example = [
  "--dpi-desync=fake,disorder2"
  "--dpi-desync-ttl=1"
  "--dpi-desync-autottl=2"
];
```
Which is preferred when the example contains a static value.

---

`literalExpression` would be useful if the example needed to demonstrate a dynamic example, such as a function application or other expression...

Contrived example of a dynamic example
```nix
example = lib.literalExpression ''
  map (s: "--" + s) [
    "dpi-desync=fake,disorder2"
    "dpi-desync-ttl=1"
    "dpi-desync-autottl=2"
  ]
'';
```
