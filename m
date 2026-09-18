From: "shimeoki" <shimeoki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] formats.kdl: init (usage ergonomics)
Date: Fri, 18 Sep 2026 10:14:15 +0000
Message-ID: <426828.c5728563345@nixpkgs.nixlore.dev>
In-Reply-To: <426828@nixpkgs.nixlore.dev>
References: <426828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426828#issuecomment-5728563345
X-GitHub-Login: shimeoki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, right now the signature of the resulting `node` function is this:

```nix
node = name: type: arguments: properties: children: { ... };
```

i think it's better if `type` goes first:

```nix
node = type: name: arguments: properties: children: { ... };
```

so that the user is able to wrap it like so:

```nix
kdl = pkgs.formats.kdl { version = 2; };
n = kdl.lib.node null;
myNode = n "name" [ arg ] { key = "val"; } [ ];
```

to avoid writing `null` every time for the annotation, since most use cases are probably going to omit it anyway.

also it just aligns better with the kdl syntax, if the user is going to write annotations:

```kdl
(date)comment "2026-09-18"
// nix: node "date" "comment" [ "2026-09-18" ] { } [ ];
```
