From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writers.writeCosh{,Bin}: init
Date: Thu, 19 Nov 2026 11:05:41 +0000
Message-ID: <590020.c7007296161@nixpkgs.nixlore.dev>
In-Reply-To: <590020@nixpkgs.nixlore.dev>
References: <590020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590020#issuecomment-7007296161
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
# cosh-test.nix
{
   system ? builtins.currentSystem,
}:

let
   pkgs = import ./. { inherit system; };
   inherit (pkgs) lib;
in
derivation {
   inherit system;
   name = "cosh-demo";
   builder = lib.getExe pkgs.cosh;
   args = [
      (pkgs.writers.writeCosh "example.chc" ''
         ("𐑣𐑧𐑤𐑴, ·𐑯𐑦𐑒𐑕\n") "out" getenv; f>;
      '')
   ];
}
```

```console
$ nix-build cosh-test.nix
/nix/store/54sqqa1gaymcf5pb3yhsw6hqiy3jaycl-cosh-demo
$ cat (nix-build cosh-test.nix)
𐑣𐑧𐑤𐑴, ·𐑯𐑦𐑒𐑕
```

Neat.
