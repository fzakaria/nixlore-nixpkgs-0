From: "leonklingele" <leonklingele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: fix GOFLAGS for structuredAttrs
Date: Mon, 05 Jan 2026 07:57:33 +0000
Message-ID: <470709.c3709321538@nixpkgs.nixlore.dev>
In-Reply-To: <470709@nixpkgs.nixlore.dev>
References: <470709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470709#issuecomment-3709321538
X-GitHub-Login: leonklingele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating from `2d293cbfa5a793b4c50d17c05ef9e385b90edf6c` to `fb7944c166a3b630f177938e478f0378e64ce108`, `nix flake check -L` now fails as following on the following Flake file:

```nix
packages = rec {
  tests = pkgs.buildGoModule {
    pname = "tests";
    version = "0.0.1";

    src = goSrc;
    vendorHash = null;
    buildTestBinaries = true;
    GOFLAGS = [ "-race" ];
  };
};
```

```
nix flake check -L
error:
       … while checking flake output 'packages'
         at /nix/store/01x5k4nlxcpyd85nnr0b9gm89rm8ff4x-source/lib.nix:43:9:
           42|       // {
           43|         ${key} = (attrs.${key} or { }) // {
             |         ^
           44|           ${system} = ret.${key};

       … while checking the derivation 'packages.aarch64-darwin.tests'
         at /nix/store/n9l9wpx1camvx6vr482k1s84k8i2k6zi-source/flake.nix:121:11:
          120|         packages = rec {
          121|           tests = pkgs.buildGoModule {
             |           ^
          122|             pname = "tests";

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The `env` attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping:
         - GOFLAGS: in `env`: "-race -mod=vendor -trimpath"; in derivation arguments: [
         "-race"
       ]
```

Any idea how we can fix this?
