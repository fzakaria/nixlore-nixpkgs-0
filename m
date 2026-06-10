From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/formats: Use .attrs.json where possible
Date: Wed, 10 Jun 2026 01:44:41 +0000
Message-ID: <524404.c4665694636@nixpkgs.nixlore.dev>
In-Reply-To: <524404@nixpkgs.nixlore.dev>
References: <524404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524404#issuecomment-4665694636
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, we didn't consider that edge-case. When `value` is null, it is omitted by structuredAttrs.

Ideally we'd see:
1. test cases added for `value = null`
2. json2yaml and/or other affected formatters handle the case where `--unwrapped` key is missing

But we could also get away with:

2. an assertion for `value = null`

or

2. an special case for `value = null`, where a different derivation is returned (e.g. `writeText name "null"`)

---

https://github.com/NixOS/nixpkgs/pull/528060 (which went straight to master) is also affected:
```
$ nix-build --expr 'with import ./. {}; (formats.toml {}).generate "foo.toml" null'
this derivation will be built:
  /nix/store/0jk4cw12kcp7fygd7nmc9ddbvd9gi4ji-foo.toml.drv
building '/nix/store/0jk4cw12kcp7fygd7nmc9ddbvd9gi4ji-foo.toml.drv'...
structuredAttrs is enabled
Error: /build/.attrs.json does not containt attribute 'value'
error: Cannot build '/nix/store/0jk4cw12kcp7fygd7nmc9ddbvd9gi4ji-foo.toml.drv'.
```

But at least there `json2x` is in-tree, so easier to fix.
