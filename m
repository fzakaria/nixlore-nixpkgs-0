From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: It's almost impossible to override the gcc version without patching nixpkgs.
Date: Mon, 04 May 2026 14:29:49 +0000
Message-ID: <516528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516528
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way that `versions.nix` is imported into `gcc/default.nix`, it is almost impossible to override the version that gets injected into `gcc/default.nix`. `majorMinorVersion` *needs* to be part of the map in `versions.nix`.
I think this should just be an argument to `default.nix`

i.e. 
```nix
{
... 
, gccVersions ? import versions.nix 
, version ? gccVersions.fromMajorMinor majorMinorVersion
}```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516528
