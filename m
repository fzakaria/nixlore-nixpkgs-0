From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pkgs.pkgsStatic.pkgsLLVM.hello` != `pkgs.pkgsLLVM.pkgsStatic.hello`
Date: Mon, 18 Aug 2025 16:05:08 +0000
Message-ID: <434755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434755
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact:
```nix
nix-repl> pkgs.pkgsLLVM.pkgsStatic.stdenv.cc.isClang
false
```

It seems like `pkgsStatic` just discards those parts of `super`'s `hostPlatform`

You can easily reproduce with a single command:
```bash
$ nix path-info --derivation 'github:NixOS/nixpkgs/nixpkgs-unstable#pkgs.pkgsStatic.pkgsLLVM.hello' 'github:NixOS/nixpkgs/nixpkgs-unstable#pkgs.pkgsLLVM.pkgsStatic.hello'
/nix/store/5mw8hprya9m2i5rh0hzdxk0xjkayc64v-hello-static-x86_64-unknown-linux-musl-2.12.2.drv
/nix/store/n63412xk7y59ijm9b65xlxq66yp44j4m-hello-static-x86_64-unknown-linux-musl-2.12.2.drv
```

(Tested on commit 32f313e49e42f715491e1ea7b306a87c16fe0388).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/434755
