From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets.foldAttrs': init
Date: Thu, 14 Aug 2025 13:37:12 +0000
Message-ID: <427473.r3120580101@nixpkgs.nixlore.dev>
In-Reply-To: <427473@nixpkgs.nixlore.dev>
References: <427473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427473#pullrequestreview-3120580101
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Most of the functionality can already be achieved with `zipAttrsWith`. If you just want one `accumulator` per attribute name.
You can use `zipAttrsWith` and do one fold operation with an accumulator like this

```nix
builtins.zipAttrsWith (name: values: foldl' (acc: v: ..) null values)  [ { a = 1; } { a = 2; } ] 
```

For your `assertUniqueAttrs` you could even skip the inner fold and directly throw (or assert) the error

```nix
builtins.zipAttrsWith (name: values: if builtins.length values > 1 then throw "this" else lib.head values)  [ { a = 1; } { a = 2; } ]
```

I'd open considering this if more convincing use-cases would be presented but as is this function doesn't really introduce a newer or cleaner way to do zipping and folding
