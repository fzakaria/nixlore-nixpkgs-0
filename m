From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elixir: simplifiy generic builder and overriding
Date: Sat, 29 Nov 2025 06:12:07 +0000
Message-ID: <453635.c3591034464@nixpkgs.nixlore.dev>
In-Reply-To: <453635@nixpkgs.nixlore.dev>
References: <453635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453635#issuecomment-3591034464
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It took me some time to figure out `overrideAttrs` so I thought I'd post here in case anyone is looking for it. Suppose you want to use an out of date Erlang version and an out of date Elixir version (please don't actually do this). First you need to override Erlang. Then you make packages using the overridden Erlang version. And finally you override the Elixir version within those packages

```nix
inherit (pkgs) beam;

erlang_24 = beam.interpreters.erlang_26.overrideAttrs rec {
  version = "24.3.4.17";

  src = pkgs.fetchFromGitHub {
    owner = "erlang";
    repo = "otp";
    tag = "OTP-${version}";
    hash = "sha256-V26pZEyFo+c+ztDDkjDNFK6LTw5xzF8gQYepWGNlGKg=";
  };
};

packages = beam.packagesWith erlang_24;

elixir_1_14 = packages.elixir_1_15.overrideAttrs rec {
  version = "1.14.5";

  src = pkgs.fetchFromGitHub {
    owner = "elixir-lang";
    repo = "elixir";
    rev = "v${version}";
    hash = "sha256-bCCTjFT+FG1hz+0H6k/izbCmi0JgO3Kkqc3LWWCs5Po=";
  };

  preBuild = ''
    patchShebangs lib/elixir/generate_app.escript
  '';
};
```
