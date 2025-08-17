From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rhai-lsp: init at 0-unstable-2022-10-25
Date: Sun, 17 Aug 2025 21:16:09 +0000
Message-ID: <434339.c3194656682@nixpkgs.nixlore.dev>
In-Reply-To: <434339@nixpkgs.nixlore.dev>
References: <434339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434339#issuecomment-3194656682
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think patch is preferred, because it does not check in thousand of lines into nixpkgs.

```nix
  patches = [
    (fetchpatch {
      name = "add-cargo-lock.patch";
      url = "https://github.com/rhaiscript/lsp/commit/77bd9052297d74320d84c7fcaa3fe75ddc211543.patch";
      sha256 = "";
    })
  ];
```

I just tried to use `fetchpatch`.  I don't think it works because `cargoHash` has to be used with `Cargo.lock` and `patchPhase` happens after that.  Any idea how to get around that?
