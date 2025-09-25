From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib/modules: moduleArgs are magic
Date: Thu, 25 Sep 2025 15:43:40 +0000
Message-ID: <446068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446068
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depending on the structured modules arguments some only get provided if the are explicitly part of structured function arguments.

## Example

The following doesn't work

```nix
args: {
  foo = args.name;
}
```

But this works

```nix
{ name, ...}args: {
  foo = args.name;
}
```

What are the reasons why the module system behaves like this?

I think this causes confusion because its unexpected magic

---
GitHub: https://github.com/NixOS/nixpkgs/issues/446068
