From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c-blosc2: skip tests with zfp override
Date: Wed, 11 Nov 2026 13:12:15 +0000
Message-ID: <586685.c6796752056@nixpkgs.nixlore.dev>
In-Reply-To: <586685@nixpkgs.nixlore.dev>
References: <586685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586685#issuecomment-6796752056
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that's something new I've learned.

Do you want me to remove the `strictDeps` and `__structuredAttrs` addition and use `optionalDrvAttr` for disabled tests? or 101-500 is ok for master?

EDIT:

```nix
disabledTests = lib.optionalDrvAttr (zfp.passthru.bitStreamWordSize != 64) [
    "test_plugin_test_zfp_rate_getitem_cells"
];
```

This doesn't work and breaks `c-blosc2` with

```
       … while evaluating derivation 'c-blosc2-3.5.0'
         whose name attribute is located at /shed/Projects/nixhome/nixpkgs/master/pkgs/stdenv/generic/make-derivation.nix:651:11

       error: expected a list but found null: null
```
