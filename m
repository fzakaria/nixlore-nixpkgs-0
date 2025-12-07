From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs.config option having unintuitive merging semantic
Date: Sun, 07 Dec 2025 10:27:25 +0000
Message-ID: <468647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468647
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs.config` is not subject to the normal merging lib.mkMerge semantic.

```nix
{
  imports = [
    { nixpkgs.config.allowUnfreePredicate = x: false; }
    { nixpkgs.config.allowUnfreePredicate = x: true; }
  ];
}
```

The snippet above would evaluate to `nixpkgs.config.allowUnfreePredicate = false` instead of saying the option has been defined multiple times.

Furthermore I would like to see this option being merged with `lib.types.functionTo lib.types.boolByOr`, so we merge these definitions point-wise returning true on any predicate satisfied.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/468647
